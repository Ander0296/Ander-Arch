## Proyecto: Ander-Arch — mi ~/.config versionado (Arch + Hyprland end-4 + stack de IA)

Objetivo: entender el estado actual de TODA mi configuración y seguir
personalizándola con Claude Code como guía: Hyprland (Lua), Quickshell (QML),
fish, kitty, yazi, scripts. Este repo se replica idéntico en varios PCs:
cada cambio versionado impacta en todos.

### Reglas de trabajo
- Antes de cambiar algo, preguntame qué prefiero: que lo haga Claude Code
  (editar archivos, ejecutar comandos, commitear) o escribirlo yo a mano.
- SÍ podés ejecutar comandos de solo lectura para explorar (ls, find, cat, rg,
  git log, git diff, git status, pacman -Q) sin pedir permiso.
- Lo haga quien lo haga: explicá qué hace cada línea con un comentario e
  indicá archivo y ubicación exacta. Si lo escribo yo, dame el bloque
  completo listo para pegar.
- Estoy aprendiendo en profundidad: explicaciones detalladas, paso a paso,
  con analogías cuando ayuden. No asumas que ya conozco un concepto.
- Priorizar simplicidad y soluciones directas; testear en alcance chico
  antes de aplicar a gran escala.
- Mi shell es fish: nunca sugieras heredocs (<<EOF); usar printf o nano.

### Reglas propias de este repo (importantes)
- Cambio versionado = cambio en TODOS mis PCs. Avisame cuando una propuesta
  tenga impacto multi-máquina (ej: el blur está apagado a propósito en
  hypr/custom/general.lua por la iGPU del PC original).
- Paquete nuevo instalado → agregarlo a pkgs-pacman.txt o pkgs-aur.txt
  + commit. Nunca dejar un paquete sin registrar.
- NO tocar ni proponer versionar: fish/conf.d/secrets.fish (secretos),
  hypr/monitors.lua y hypr/workspaces.lua (por máquina), y los colores
  generados por matugen. Están ignorados a propósito.
- El .gitignore es whitelist (/* al inicio): un archivo nuevo en la raíz
  necesita su línea !/archivo para versionarse.
- En hypr/: la carpeta hyprland/ es la base de end-4; MIS cambios van
  siempre en hypr/custom/ (env, execs, general, keybinds, rules, variables).
- Quickshell: quickshell/ii/scripts/colors/applycolor.sh tiene mi fix
  (apply_anyterm desactivado); upstream lo pisa al actualizar end-4.
- Quickshell: quickshell/ii/modules/ii/overlay/Overlay.qml tiene mi fix (el Loader
  también se activa si states.json tiene un widget pineado, para que la imagen
  flotante arranque sola); upstream lo pisa al actualizar end-4.
- Quickshell: quickshell/ii/modules/ii/onScreenKeyboard/layouts.js tiene mi layout
  "Dvorak (alt. intl.)" (etiquetas dvorak, mismos keycodes que el US) y se activa
  desde illogical-impulse/config.json → osk.layout; upstream lo pisa al actualizar end-4.
- Quickshell: quickshell/ii/panelFamilies/IllogicalImpulseFamily.qml tiene mi fix
  (`extraCondition: false` en el PanelLoader de Background): el fondo lo dibuja
  skwd-wall, no Quickshell. Upstream lo pisa al actualizar end-4.
- Fondos: skwd-wall v2 (Ctrl+Super+T; en yazi m+w usa `skwd-helm apply`).
  Matugen APAGADO a propósito (wallpaperTheming en false): colores por defecto.
  Lo de end-4 que lo usa (matugen/, kde-material-you-colors/, colores en fish y
  kitty, esquema MaterialYouDark de KDE) se deja TAL CUAL viene de end-4: no
  tocarlo. Mis extensiones (plantillas de yazi y ttyper) se quitaron. El paquete
  matugen lo pide illogical-impulse-fonts-themes: no desinstalarlo. Pasos por PC
  en README fase 8.
- Teclado dvorak-alt-intl: tenerlo en cuenta al proponer keybinds.
- Commits en español, mensaje corto de qué cambié.

### Estructura modular
- hypr/ → Hyprland 0.57 en Lua nativo (NO hyprlang/.conf viejo).
- quickshell/ → shell gráfico illogical-impulse completo (QML).
- fish/ → config.fish, functions/ y todo conf.d/.
- nvim/ → LazyVim casi de fábrica (reinstalado de cero, commit c7016a0; ya no
  tiene CLAUDE.md propio). Lo mío va en nvim/lua/plugins/ (hoy: colorscheme.lua,
  tokyonight transparente). Engram tiene un project "nvim" con historia de la config vieja.
- bootstrap.sh + pkgs-*.txt + README.md → sistema de replicación multi-PC.
- transcriptor/ → transcriptor del audio del sistema (Python + Groq Whisper),
  con su propio README. La clave vive en ~/.local/share/transcriptor/groq.key,
  FUERA del repo. Binds: CTRL+SUPER+ALT+R grabar, +P elegir materia, +D duda.
  OJO al tocar la captura: `pw-record --target <sink>.monitor` NO falla si el
  destino no existe, se engancha al MICRÓFONO. Ver el README.
- Waydroid → Android en contenedor, para leer en la app Kindle (Kindle para PC
  murió el 30/06/2026 y la versión web no abre libros de diseño fijo). Los paquetes
  ya están en pkgs-*.txt y el bind es SUPER+CTRL+ALT+G. Pasos POR MÁQUINA (no se versionan):
  1. `sudo waydroid init -s GAPPS`
  2. Si ufw está activo: `sudo ufw allow 67`, `allow 53`, `default allow FORWARD` (sin esto Android no tiene internet).
  3. `sudo systemctl enable --now waydroid-container`
  4. Traductor ARM (Kindle viene solo para ARM): `sudo waydroid-extras install libhoudini` con Intel, `libndk` con AMD.
  5. Certificar Play Store: sacar el GSF android_id con
     `sudo waydroid shell -- sh -c "ANDROID_RUNTIME_ROOT=/apex/com.android.runtime ANDROID_DATA=/data ANDROID_TZDATA_ROOT=/apex/com.android.tzdata ANDROID_I18N_ROOT=/apex/com.android.i18n sqlite3 /data/data/com.google.android.gsf/databases/gservices.db \"select value from main where name='android_id';\""`
     y registrarlo en google.com/android/uncertified (el ID es distinto en cada PC).
  6. Reiniciar: `waydroid session stop; and waydroid show-full-ui`.
  7. En Android: Settings → System → Physical keyboard → Keyboard layouts → dejar
     SOLO "English (US), Dvorak style" (Waydroid ignora la distribución de Linux).
  Con NVIDIA, Waydroid necesita ajustes extra: revisarlo antes de empezar.
- wireplumber/ → un solo ajuste: que los auriculares BT no se vayan solos a
  modo headset (bajaría toda la salida a calidad teléfono).
- Vimium (Brave) y Vimium+ (Obsidian) → no se versionan (perfil de Brave y vault
  ~/Documents/Vim). POR MÁQUINA, cambiar los caracteres de las etiquetas de `f` a
  la fila central dvorak `aoeuidhtns`:
  1. Brave: instalar Vimium desde la Chrome Web Store → Options → Advanced Options
     → "Characters used for link hints" → Save changes.
  2. Obsidian: Settings → Vimium+ → "Hint characters" (se guarda solo; queda en
     .obsidian/plugins/vimium-plus/data.json → hintChars).
  3. Gmail: activar sus atajos (⚙ → Ver todos los ajustes → General →
     "Habilitar combinaciones de teclas" → Guardar cambios). En Vimium → Excluded
     URLs and keys, la regla de fábrica `https?://mail.google.com/*` viene con Keys
     vacío (Vimium apagado en Gmail): poner `jkouexrac#/` → Save changes.
  4. Claude Code: `/config` → Editor mode → vim (queda en ~/.claude.json, fuera
     del repo). Para leer el chat con j/k: Ctrl+O (con "tui": "fullscreen", el
     historial de kitty no tiene la conversación).

### Engram
- El project es "ander-arch" (basename real de esta carpeta, NO inventar otro
  nombre). Guardá ahí el inventario inicial y cada decisión que tomemos.

### CodeGraph
- Activo en este proyecto (.codegraph/ presente). Usar codegraph_explore
  para navegación de código antes de grep/Read.
- .codegraph/ NO se versiona (lo ignora el /*): en cada PC nuevo hay que
  correr `codegraph init` una vez.
