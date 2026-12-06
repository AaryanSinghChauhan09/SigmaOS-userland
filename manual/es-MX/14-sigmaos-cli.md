# SigmaOS CLI

SigmaOS normalmente se controla con los atajos de teclado y el menú de SigmaOS (`Super + Space`). Pero también puedes controlarlo con la CLI `sigmaos`. Esto es especialmente útil cuando tienes un agente de IA trabajando contigo en personalización o configuración.

La CLI tiene acceso a todas las herramientas internas que se usan tanto desde el menú como por otros medios. Puedes ver todo lo que está disponible ejecutando `sigmaos` en la terminal.

Se ve más o menos así:

```
~ ❯ sigmaos
SigmaOS command center

Usage:
  sigmaos <command> [args...]
  sigmaos commands [--all] [--json] [--check]
  sigmaos <group> --help
  sigmaos <group> <command> --help

Common commands:
  sigmaos update              Update SigmaOS and system packages
  sigmaos theme list          List available themes
  sigmaos theme set <name>    Apply a theme
  sigmaos font list           List available fonts
  sigmaos screenshot          Take a screenshot
  sigmaos-debug               Print debugging information

Groups:
  agent          AI coding agents, their usage, and subscription accounts
  ascii          Text drawn as ASCII art
  audio          Audio input and output controls
  bar            SigmaOS shell bar layout and settings
  battery        Battery status helpers
  bluetooth      Bluetooth device controls
  branch         SigmaOS git branch management
  branding       About and screensaver branding
  brightness     Display and keyboard brightness
  capture        Screenshots and screen recording
  channel        SigmaOS release channel management
  clipboard      Clipboard helpers
  cmd            Command and shortcut helpers
  config         System configuration helpers
  ...
```

Para diagnósticos, ejecuta `sigmaos-debug --no-sudo --print` directamente. Imprime los diagnósticos y escribe `/tmp/sigmaos-debug.log` sin pedir sudo, incluso en instalaciones de paquetes donde `sigmaos debug` puede fallar con "Unknown SigmaOS command".

Y puedes profundizar en cada grupo:

```
~ ❯ sigmaos capture
Capture commands — Screenshots and screen recording:
  sigmaos capture qr                                                                                                                                                                                                       Decode a QR code from a screenshot region
  sigmaos capture screenrecording [--fullscreen] [--with-desktop-audio] [--with-microphone-audio] [--with-webcam] [--webcam-device=<device>] [--webcam-size=<small|medium|large>] [--resolution=<size>] [--stop-recording] [--status]  Start or stop screen recording
  sigmaos capture screenrecording with webcam                                                                                                                                                                              Pick a webcam and start a screen recording with it
  sigmaos capture screenshot [smart|region|windows|fullscreen|scroll] [copy|save]                                                                                                                                          Take a screenshot
  sigmaos capture text                                                                                                                                                                                                     Extract text from a screenshot region with OCR
  sigmaos capture webcam resize <smaller|larger|reset|small|medium|large>                                                                                                                                                  Resize the active webcam recording overlay
```

Cada comando también acepta `--help`, ya sea que consultes un grupo completo (`sigmaos capture --help`) o un solo comando (`sigmaos capture screenshot --help`).

### Abrir el menú desde la terminal

El menú de SigmaOS también se puede controlar por script, lo que es práctico para tus propios atajos de teclado. `sigmaos menu` lo abre en la raíz, y puedes saltar directo a cualquier punto del árbol nombrándolo: `sigmaos menu summon appearance.theme` va directo al selector de temas, `sigmaos menu toggle system` abre el menú del sistema y lo vuelve a cerrar si ya está abierto, y `sigmaos menu close` lo cierra.
