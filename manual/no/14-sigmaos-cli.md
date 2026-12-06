# SigmaOS CLI

SigmaOS styres vanligvis med hurtigtastene og SigmaOS-menyen (`Super + Space`). Men du kan også styre det med `sigmaos` CLI-en. Dette er spesielt nyttig når du lar en AI-agent jobbe med deg med tilpasning eller konfigurasjon.

CLI-en har tilgang til alle de interne verktøyene som brukes både via menyen og ellers. Du kan se alt som er tilgjengelig ved å kjøre `sigmaos` i terminalen.

Det ser omtrent slik ut:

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

For diagnostikk kjører du `sigmaos-debug --no-sudo --print` direkte. Den skriver ut diagnostikk og skriver `/tmp/sigmaos-debug.log` uten å be om sudo, også på pakkeinstallasjoner der `sigmaos debug` kan feile med "Unknown SigmaOS command".

Og du kan grave dypere i hver eneste gruppe:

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

Alle kommandoer tar også `--help`, enten du spør om en hel gruppe (`sigmaos capture --help`) eller en enkeltkommando (`sigmaos capture screenshot --help`).

### Åpne menyen fra terminalen

SigmaOS-menyen kan også skriptes, noe som er hendig for dine egne tastebindinger. `sigmaos menu` åpner den på rotnivå, og du kan hoppe rett til ethvert punkt i treet ved å navngi det: `sigmaos menu summon appearance.theme` går rett til temavelgeren, `sigmaos menu toggle system` åpner systemmenyen og lukker den igjen hvis den allerede er oppe, og `sigmaos menu close` legger den bort.
