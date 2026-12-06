# SigmaOS CLI

SigmaOS обикновено се управлява чрез клавишните комбинации и менюто SigmaOS (`Super + Space`). Но можете да го управлявате и чрез `sigmaos` CLI. Това е особено полезно, когато AI агент работи заедно с вас по персонализиране или конфигуриране.

CLI има достъп до всички вътрешни инструменти, които се използват както чрез менюто, така и по други начини. Можете да видите всичко налично, като изпълните `sigmaos` в терминала.

Изглежда приблизително така:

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

За диагностика изпълнете директно `sigmaos-debug --no-sudo --print`. То отпечатва диагностика и записва `/tmp/sigmaos-debug.log`, без да изисква sudo, включително при инсталации на пакети, при които `sigmaos debug` може да се провали с "Unknown SigmaOS command".

И можете да навлезете по-дълбоко във всяка група:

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

Всяка команда приема и `--help`, независимо дали питате цяла група (`sigmaos capture --help`) или отделна команда (`sigmaos capture screenshot --help`).

### Отваряне на менюто от терминала

Менюто SigmaOS също може да се управлява чрез скриптове, което е удобно за собствените ви клавишни комбинации. `sigmaos menu` го отваря в основата, а можете да преминете директно към всяка точка от дървото, като я назовете: `sigmaos menu summon appearance.theme` отива направо към избора на тема, `sigmaos menu toggle system` отваря системното меню и го затваря отново, ако вече е отворено, а `sigmaos menu close` го прибира.
