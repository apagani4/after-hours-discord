#!/usr/bin/env bash
set -euo pipefail

# Choose a Vencord theme and image, then embed the image as a data URL so Discord
# does not depend on remote image hosts or file:// access permissions.

if ! command -v zenity >/dev/null 2>&1; then
  printf 'Este script necesita zenity para mostrar los selectores gráficos.\n' >&2
  exit 1
fi

declare -a labels=() dirs=()
add_instance() {
  local label="$1" path="$2"
  if [[ -d "$path" ]]; then
    labels+=("$label — $path")
    dirs+=("$path")
  fi
}

add_instance 'Vencord' "$HOME/.config/Vencord/themes"
add_instance 'Vesktop (Vencord)' "$HOME/.config/vesktop/themes"
add_instance 'Discord (Vencord)' "$HOME/.config/discord/Vencord/themes"

if ((${#dirs[@]} == 0)); then
  zenity --error --text='No encontré carpetas de temas de Vencord en las ubicaciones habituales.'
  exit 1
fi

if ((${#dirs[@]} > 1)); then
  args=()
  for i in "${!dirs[@]}"; do args+=("${i}" "${labels[$i]}"); done
  selected=$(zenity --list --title='Elegir Discord/Vencord' --text='¿En qué instalación quieres cambiar el fondo?' --column='N.º' --column='Instalación' --hide-column=1 --print-column=1 "${args[@]}") || exit 0
  theme_dir="${dirs[$selected]}"
else
  theme_dir="${dirs[0]}"
fi

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
theme_name='After-Hours.theme.css'
theme_file="$theme_dir/$theme_name"
theme_source="$script_dir/../$theme_name"
if [[ ! -f "$theme_source" ]]; then
  # A downloaded/copied script may not retain the repository layout. In that
  # case, update the existing theme in the selected Vencord themes folder.
  if [[ -f "$theme_file" ]]; then
    theme_source="$theme_file"
  else
    zenity --error --text="No encuentro $theme_name junto al script ni en la carpeta de temas elegida. Copia el CSS del tema a esa carpeta y vuelve a intentarlo."
    exit 1
  fi
fi
if [[ -e "$theme_file" ]]; then
  if ! zenity --question --title='Actualizar tema' --text="Se actualizará $(basename "$theme_file") en la instalación elegida y se le aplicará la foto. ¿Continuar?"; then exit 0; fi
fi

image=$(zenity --file-selection --title='Elegir fotografía de fondo (JPG, PNG o WebP)' --file-filter='Fotos raster | *.jpg *.jpeg *.png *.webp') || exit 0
if [[ ! -f "$image" || "${image,,}" != *.jpg && "${image,,}" != *.jpeg && "${image,,}" != *.png && "${image,,}" != *.webp ]]; then
  zenity --error --text='Selecciona una foto JPG, JPEG, PNG o WebP.'
  exit 1
fi
wallpaper_blur=$(zenity --scale --title='Desenfoque del fondo' --text='Elige el desenfoque de la foto. Esto no cambia el blur de los paneles de Discord.' --min-value=0 --max-value=20 --value=0 --step=1) || exit 0

THEME_SOURCE="$theme_source" python3 - "$theme_file" "$image" "$wallpaper_blur" <<'PY'
import base64
import mimetypes
import os
import re
import sys
import tempfile

theme_path, image_path, blur = sys.argv[1:]
source_path = os.environ.get("THEME_SOURCE")
mime = mimetypes.guess_type(image_path)[0]
if mime not in {"image/jpeg", "image/png", "image/webp"}:
    raise SystemExit("El archivo seleccionado no es una foto JPEG, PNG o WebP.")
with open(image_path, "rb") as f:
    raw_image = f.read()
if not (raw_image.startswith(b"\xff\xd8\xff") or raw_image.startswith(b"\x89PNG\r\n\x1a\n") or (raw_image.startswith(b"RIFF") and raw_image[8:12] == b"WEBP")):
    raise SystemExit("El contenido del archivo no coincide con una foto JPEG, PNG o WebP.")
payload = base64.b64encode(raw_image).decode("ascii")
data_url = f"url(data:{mime};base64,{payload})"

try:
    with open(source_path, "r", encoding="utf-8") as f:
        css = f.read()
except UnicodeDecodeError:
    raise SystemExit("El archivo elegido como tema no es texto CSS UTF-8. Vuelve a ejecutar el script y selecciona un archivo .css.")
pattern = re.compile(r"(--app-bg\s*:\s*)(?:url\([^)]*\)|none)(\s*!important\s*)?(;)", re.IGNORECASE)
css, count = pattern.subn(lambda m: m.group(1) + data_url + (m.group(2) or "") + m.group(3), css, count=1)
if count != 1:
    raise SystemExit(f"No encontré una declaración --app-bg compatible en {source_path}. Actualiza el CSS del tema y vuelve a intentarlo.")
blur_pattern = re.compile(r"(--wallpaper-blur\s*:\s*)[0-9.]+px(\s*;)")
css, blur_count = blur_pattern.subn(lambda m: m.group(1) + blur + "px" + m.group(2), css, count=1)
if blur_count != 1:
    raise SystemExit("No encontré la variable --wallpaper-blur en el CSS.")

fd, temp_path = tempfile.mkstemp(prefix=".theme-wallpaper-", suffix=".css", dir=os.path.dirname(theme_path))
try:
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        f.write(css)
    os.replace(temp_path, theme_path)
except Exception:
    try:
        os.unlink(temp_path)
    except FileNotFoundError:
        pass
    raise
print(f"Fondo actualizado en {theme_path}")
PY

zenity --info --title='Fondo actualizado' --text="Foto y desenfoque aplicados en:\n$theme_file\n\nReinicia Discord o recarga Vencord si el cambio no aparece al momento."
