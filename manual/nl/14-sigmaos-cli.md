# SigmaOS CLI

SigmaOS wordt meestal bediend via de sneltoetsen en het SigmaOS-menu (`Super + Space`). Maar je kunt het ook bedienen via de `sigmaos` CLI. Dit is vooral handig wanneer je een AI-agent met je laat meewerken aan aanpassingen of configuratie.

De CLI heeft toegang tot alle interne tooling die zowel via het menu als anderszins wordt gebruikt. Je kunt alles wat beschikbaar is zien door `sigmaos` in de terminal uit te voeren.

Het ziet er ongeveer zo uit:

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

Voor diagnostiek voer je `sigmaos-debug --no-sudo --print` rechtstreeks uit. Het print diagnostische gegevens en schrijft `/tmp/sigmaos-debug.log` zonder om sudo te vragen, ook bij pakketinstallaties waarbij `sigmaos debug` kan falen met "Unknown SigmaOS command".

En je kunt dieper in elke groep duiken:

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

Elke opdracht accepteert ook `--help`, of je nu een hele groep vraagt (`sigmaos capture --help`) of een enkele opdracht (`sigmaos capture screenshot --help`).

### Het menu openen vanuit de terminal

Het SigmaOS-menu is ook scriptbaar, wat handig is voor je eigen sneltoetsen. `sigmaos menu` opent het bij de root, en je kunt rechtstreeks naar elk punt in de boom springen door het te benoemen: `sigmaos menu summon appearance.theme` gaat direct naar de themakiezer, `sigmaos menu toggle system` opent het systeemmenu en sluit het weer als het al openstaat, en `sigmaos menu close` sluit het.
