# SigmaOS CLI

Karaniwang kinokontrol ang SigmaOS sa pamamagitan ng mga hotkey at ng SigmaOS menu (`Super + Space`). Ngunit maaari mo rin itong kontrolin sa pamamagitan ng `sigmaos` CLI. Lalo itong kapaki-pakinabang kapag may AI agent kang katrabaho sa customization o configuration.

May access ang CLI sa lahat ng internal tooling na ginagamit kapwa sa pamamagitan ng menu at sa iba pang paraan. Makikita mo ang lahat ng available sa pamamagitan ng pagpapatakbo ng `sigmaos` sa terminal.

Mukhang ganito ito:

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

Para sa diagnostics, patakbuhin nang direkta ang `sigmaos-debug --no-sudo --print`. Nagpi-print ito ng diagnostics at nagsusulat ng `/tmp/sigmaos-debug.log` nang hindi humihingi ng sudo, kabilang na sa mga package install kung saan maaaring mabigo ang `sigmaos debug` na may "Unknown SigmaOS command".

At maaari kang sumisid nang mas malalim sa bawat group:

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

Tumatanggap din ng `--help` ang bawat command, tanungin mo man ang isang buong group (`sigmaos capture --help`) o isang command lang (`sigmaos capture screenshot --help`).

### Pagbubukas ng menu mula sa terminal

Scriptable rin ang SigmaOS menu, na kapaki-pakinabang para sa sarili mong mga keybinding. Binubuksan ito ng `sigmaos menu` sa root, at maaari kang dumiretso sa anumang punto sa tree sa pamamagitan ng pagbanggit dito: dumidiretso ang `sigmaos menu summon appearance.theme` sa theme picker, binubuksan ng `sigmaos menu toggle system` ang system menu at isinasara itong muli kung nakabukas na ito, at itinatabi ito ng `sigmaos menu close`.
