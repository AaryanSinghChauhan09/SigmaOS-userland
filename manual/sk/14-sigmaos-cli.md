# SigmaOS CLI

SigmaOS sa zvyčajne ovláda pomocou klávesových skratiek a menu SigmaOS (`Super + Space`). Môžete ho však ovládať aj cez CLI `sigmaos`. To je obzvlášť užitočné, keď s vami na prispôsobení alebo konfigurácii spolupracuje AI agent.

CLI má prístup ku všetkým interným nástrojom, ktoré sa používajú cez menu aj inak. Všetko, čo je k dispozícii, si môžete pozrieť spustením `sigmaos` v termináli.

Vyzerá to približne takto:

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

Na diagnostiku spustite priamo `sigmaos-debug --no-sudo --print`. Vypíše diagnostiku a zapíše `/tmp/sigmaos-debug.log` bez výzvy na sudo, a to aj pri inštaláciách balíkov, kde `sigmaos debug` môže zlyhať s hlásením "Unknown SigmaOS command".

A do každej skupiny sa môžete ponoriť hlbšie:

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

Každý príkaz podporuje aj `--help`, či už sa pýtate celej skupiny (`sigmaos capture --help`), alebo jedného príkazu (`sigmaos capture screenshot --help`).

### Otvorenie menu z terminálu

Menu SigmaOS sa dá aj skriptovať, čo sa hodí pre vaše vlastné klávesové skratky. `sigmaos menu` ho otvorí na najvyššej úrovni a zadaním názvu môžete skočiť priamo na ľubovoľný bod v strome: `sigmaos menu summon appearance.theme` prejde rovno na výber témy, `sigmaos menu toggle system` otvorí systémové menu a znova ho zatvorí, ak už je otvorené, a `sigmaos menu close` ho skryje.
