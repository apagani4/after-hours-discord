# After Hours (Discord)

Tema oscuro translúcido para Discord (Vencord, Vesktop, Equicord y similares) con paleta nocturna en tonos ciruela, violeta, rosa y acentos coral/oro. Funciona como un único archivo CSS autónomo sin scripts ni imágenes externas: si no configuras ningún fondo, usa el degradado `--ah-art` incluido en CSS puro.

Versión actual del tema: `0.11.11`.

## Qué incluye

- `After-Hours.theme.css` — el tema completo (autónomo, `--ah-wallpaper: none;` por defecto).
- `tools/ah-wallpaper` — utilidad opcional en Bash (`1.1.0`) para redimensionar/incrustar una imagen local en tu `quickCss.css` (o `custom.css`) sin tocar el `.theme.css`.

## Instalar el tema

1. Descarga `After-Hours.theme.css` en tu carpeta de temas del cliente (en Vencord: **Ajustes → Vencord → Themes → Open Themes Folder**).
2. Actívalo desde la lista de temas locales y usa un tema oscuro de Discord (`Dark`, `Darker` o `Midnight`).
3. Si prefieres añadirlo como tema online, usa el enlace *Raw*:

    https://raw.githubusercontent.com/apagani4/after-hours-discord/main/After-Hours.theme.css

Para usar un fondo por URL o ajustar desenfoque y velo desde QuickCSS, puedes sobrescribir estas variables:

    html:root {
      --ah-wallpaper: none;
      --ah-wallpaper-blur: 1px;
      --ah-wallpaper-shade: .12;
      --ah-wallpaper-position: center;
      --ah-wallpaper-size: cover;
    }

## Usar un fondo local (`tools/ah-wallpaper`, opcional)

El script guarda tu fondo como `data:` URI dentro de un bloque marcado (`/* AH-WALLPAPER-START */ ... /* AH-WALLPAPER-END */`) en `quickCss.css` o `custom.css`, crea copia `.bak` y no modifica el `.theme.css`.

    chmod +x tools/ah-wallpaper

    # Ver clientes detectados y estado actual
    ./tools/ah-wallpaper --status

    # Simular sin escribir archivos
    ./tools/ah-wallpaper --dry-run /ruta/a/imagen.jpg 2px .18

    # Aplicar (imagen, blur y shade)
    ./tools/ah-wallpaper /ruta/a/imagen.jpg 2px .18

    # Quitar el fondo y volver a --ah-art
    ./tools/ah-wallpaper --reset

Conversores soportados (opcionales): ImageMagick (`magick` o `convert`), `cwebp` o `sips` en macOS. Sin conversores, incrusta directamente imágenes ligeras (600 KiB o menos) o con `--raw`. Si tu `quickCss.css` supera ~300 KiB, evita abrir el editor gráfico *Edit QuickCSS* en Discord.

## Estado y limitaciones conocidas

- **Probado en:** Linux (Hyprland) con Vencord. En `0.11.11` quedan coherentes el chat principal, titlebar, rail (`Home` e insignias numéricas), miembros, tarjetas `Activity`, etiquetas `APP`, composer, dock inferior y blur de Ajustes.
- **Límites asumidos en `0.11.11`:** el menú desplegable del servidor (`Events / Members / Server Boosts`) y los botones inferiores `+` y Descubrir del rail conservan estilo nativo de Discord porque sus clases efectivas no se han inspeccionado con DevTools en vivo.
- **Sin validar todavía:** pantallas secundarias completas (perfil lateral en DM, llamadas con vídeo/pantalla compartida y pestañas de configuración tras los últimos ajustes) y ejecución real de `tools/ah-wallpaper` en macOS, Windows (Git Bash) y Flatpak.

## Procedencia y notas

- La rama `0.11.x` está escrita desde cero como implementación CSS propia. La idea general de fondo configurable con blur y velo toma referencia conceptual de *Frosted Glass* de Gibbu; la rama histórica previa (`0.10.x`, no incluida aquí) derivaba de *Translucence* de CapnKitten.
- No se incluyen fondos con derechos de terceros ni capturas privadas.
- Si encuentras algún fallo o tienes un ajuste concreto, puedes abrir un *issue* indicando tu cliente (Vencord, Vesktop, etc.) y sistema.
