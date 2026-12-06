# SigmaOS CLI

SigmaOS се обично контролише помоћу пречица на тастатури и SigmaOS менија (`Super + Space`). Али њиме можете управљати и преко `sigmaos` CLI-ја. Ово је посебно корисно када са вама на прилагођавању или конфигурисању ради неки AI агент.

CLI има приступ свим интерним алатима који се користе и преко менија и на друге начине. Све што је доступно можете видети покретањем команде `sigmaos` у терминалу.

Изгледа отприлике овако:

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

За дијагностику, покрените директно `sigmaos-debug --no-sudo --print`. Исписује дијагностику и уписује `/tmp/sigmaos-debug.log` без тражења sudo лозинке, укључујући и при инсталацији пакета где `sigmaos debug` може да закаже са „Unknown SigmaOS command“.

А сваку групу можете истражити дубље:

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

Свака команда прихвата и `--help`, било да питате целу групу (`sigmaos capture --help`) или једну команду (`sigmaos capture screenshot --help`).

### Отварање менија из терминала

SigmaOS мени се такође може покретати из скрипти, што је згодно за ваше сопствене пречице на тастатури. `sigmaos menu` га отвара на корену, а можете скочити директно на било коју тачку у стаблу тако што је именујете: `sigmaos menu summon appearance.theme` води право на избор теме, `sigmaos menu toggle system` отвара системски мени и поново га затвара ако је већ отворен, а `sigmaos menu close` га склања.
