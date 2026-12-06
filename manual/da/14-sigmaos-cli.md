# SigmaOS CLI

SigmaOS styres normalt via genvejstasterne og SigmaOS-menuen (`Super + Space`). Men du kan også styre det via `sigmaos` CLI'en. Det er især nyttigt, når du har en AI-agent til at arbejde sammen med dig om tilpasning eller konfiguration.

CLI'en har adgang til alle de interne værktøjer, der bruges både via menuen og på anden vis. Du kan se alt, hvad der er tilgængeligt, ved at køre `sigmaos` i terminalen.

Det ser nogenlunde sådan her ud:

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

Til diagnostik skal du køre `sigmaos-debug --no-sudo --print` direkte. Den udskriver diagnostik og skriver `/tmp/sigmaos-debug.log` uden at bede om sudo, også ved pakkeinstallationer, hvor `sigmaos debug` kan fejle med "Unknown SigmaOS command".

Og du kan dykke dybere ned i hver gruppe:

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

Hver kommando tager også `--help`, uanset om du spørger en hel gruppe (`sigmaos capture --help`) eller en enkelt kommando (`sigmaos capture screenshot --help`).

### Åbning af menuen fra terminalen

SigmaOS-menuen kan også scriptes, hvilket er praktisk til dine egne tastebindinger. `sigmaos menu` åbner den ved roden, og du kan springe direkte til ethvert punkt i træet ved at navngive det: `sigmaos menu summon appearance.theme` går direkte til temavælgeren, `sigmaos menu toggle system` åbner systemmenuen og lukker den igen, hvis den allerede er oppe, og `sigmaos menu close` lukker den væk.
