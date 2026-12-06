# SigmaOS CLI

Обычно SigmaOS управляют с помощью горячих клавиш и меню SigmaOS (`Super + Space`). Но управлять им можно и через CLI `sigmaos`. Это особенно полезно, когда ИИ-агент помогает вам с кастомизацией или настройкой.

У CLI есть доступ ко всем внутренним инструментам, которые используются как через меню, так и в других местах. Всё доступное можно посмотреть, выполнив `sigmaos` в терминале.

Выглядит это примерно так:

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

Для диагностики запускайте `sigmaos-debug --no-sudo --print` напрямую. Он выводит диагностику и записывает `/tmp/sigmaos-debug.log`, не запрашивая sudo, в том числе при установке пакетов, где `sigmaos debug` может завершиться ошибкой "Unknown SigmaOS command".

И можно углубиться в каждую группу:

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

У каждой команды есть и `--help` — будь то для всей группы (`sigmaos capture --help`) или для отдельной команды (`sigmaos capture screenshot --help`).

### Открытие меню из терминала

Меню SigmaOS тоже можно скриптовать, что удобно для собственных сочетаний клавиш. `sigmaos menu` открывает его в корне, а назвав нужный пункт, можно сразу перейти к любому месту в дереве: `sigmaos menu summon appearance.theme` сразу открывает выбор темы, `sigmaos menu toggle system` открывает системное меню и снова закрывает его, если оно уже открыто, а `sigmaos menu close` его убирает.
