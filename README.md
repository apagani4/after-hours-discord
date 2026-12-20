# After Hours (Discord)

Tema oscuro translúcido para Discord (Vencord, Vesktop, Equicord y similares) basado en *Translucence* de CapnKitten y recoloreado con la paleta nocturna de After Hours. No incluye fondos privados ni `data:image`: por defecto `--app-bg` es `none`.

Versión actual del tema: `11.4`.

## Qué incluye

- `After-Hours.theme.css` — hoja de estilos completa (`--app-bg: none;` por defecto).
- `tools/set-discord-theme-wallpaper.sh` — script interactivo en Bash (`zenity` + `python3`) para elegir la instalación, una imagen local (`JPG`, `PNG` o `WebP`) y el desenfoque del fondo (`--wallpaper-blur` de `0` a `20px`).

## Instalar el tema

1. Copia `After-Hours.theme.css` en tu carpeta de temas del cliente (en Vencord: **Ajustes → Vencord → Themes → Open Themes Folder**).
2. Actívalo desde la lista de temas locales con un tema oscuro de Discord.
3. Si prefieres añadirlo como tema online, usa el enlace *Raw*:

    https://raw.githubusercontent.com/apagani4/after-hours-discord/main/After-Hours.theme.css

Variables principales disponibles en `:root` (o desde QuickCSS):

    :root {
      --app-bg: none;
      --wallpaper-blur: 0px;
      --app-blur: 7px;
      --app-margin: 24px;
      --app-radius: 18px;
      --main-rgb: 55,35,79;
      --main-content-opacity: 0.30;
      --sidebar-opacity: 0.68;
      --accent-hue: 275;
      --accent-saturation: 42%;
      --accent-lightness: 53%;
    }

## Cambiar el fondo local (`tools/set-discord-theme-wallpaper.sh`)

El script lee `After-Hours.theme.css` sin modificarlo, incrusta la foto como `data:` URI y escribe una copia en la carpeta de temas que elijas (requiere `zenity` y `python3`):

    chmod +x tools/set-discord-theme-wallpaper.sh
    ./tools/set-discord-theme-wallpaper.sh

Notas prácticas:
- Si tu tema instalado es un enlace simbólico al repositorio, el script lo sustituye por un archivo normal para no ensuciar Git.
- El script no redimensiona la imagen: usar fotos muy pesadas aumentará el tamaño del `.theme.css` instalado.

## Estado y versiones

- **Versión `11.4`:** pendiente de validación visual completa tras su publicación.
- **Rama propia anterior (`0.11.13`):** conservada en el tag [`v0.11.13`](../../releases/tag/v0.11.13) junto con `tools/ah-wallpaper`.

## Procedencia y licencia

- La base de estilos de componentes de `11.4` procede de *Translucence* de CapnKitten. La regla `.bd-notice .bd-notice-close` referencia el icono `close.svg` de *Material-Discord* de CapnKitten.
- El archivo `LICENSE` (MIT) aplica únicamente a los scripts, ajustes de paleta y documentación propios; el código e iconos de terceros conservan sus términos y autoría originales.
- No se incluyen fondos con derechos de terceros ni capturas privadas.
