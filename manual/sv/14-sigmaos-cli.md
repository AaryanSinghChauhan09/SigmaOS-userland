# SigmaOS CLI

SigmaOS styrs vanligtvis via kortkommandon och SigmaOS-menyn (`Super + Space`). Men du kan också styra det via `sigmaos` CLI. Det är särskilt användbart när du låter en AI-agent arbeta med dig med anpassning eller konfiguration.

CLI:t har tillgång till alla interna verktyg som används både via menyn och på andra sätt. Du kan se allt som är tillgängligt genom att köra `sigmaos` i terminalen.

Det ser ut ungefär så här:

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

För diagnostik, kör `sigmaos-debug --no-sudo --print` direkt. Den skriver ut diagnostik och skriver `/tmp/sigmaos-debug.log` utan att fråga efter sudo, även på paketinstallationer där `sigmaos debug` kan misslyckas med "Unknown SigmaOS command".

Och du kan fördjupa dig i varje grupp:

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

Varje kommando tar också `--help`, oavsett om du frågar om en hel grupp (`sigmaos capture --help`) eller ett enskilt kommando (`sigmaos capture screenshot --help`).

### Öppna menyn från terminalen

SigmaOS-menyn kan också skriptas, vilket är praktiskt för dina egna tangentbindningar. `sigmaos menu` öppnar den vid roten, och du kan hoppa direkt till valfri punkt i trädet genom att namnge den: `sigmaos menu summon appearance.theme` går direkt till temaväljaren, `sigmaos menu toggle system` öppnar systemmenyn och stänger den igen om den redan är öppen, och `sigmaos menu close` stänger den.
