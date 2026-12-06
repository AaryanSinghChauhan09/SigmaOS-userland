# SigmaOS CLI

SigmaOS зазвичай керують за допомогою гарячих клавіш і меню SigmaOS (`Super + Space`). Але ви також можете керувати нею через CLI `sigmaos`. Це особливо корисно, коли агент ШІ працює з вами над налаштуванням або конфігурацією.

CLI має доступ до всіх внутрішніх інструментів, які використовуються як через меню, так і в інший спосіб. Ви можете побачити все доступне, запустивши `sigmaos` в терміналі.

Виглядає це приблизно так:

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

Для діагностики запускайте `sigmaos-debug --no-sudo --print` напряму. Він виводить діагностику й записує `/tmp/sigmaos-debug.log`, не запитуючи sudo, зокрема під час встановлення пакунків, коли `sigmaos debug` може завершитися з помилкою "Unknown SigmaOS command".

І ви можете глибше зануритися в кожну групу:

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

Кожна команда також приймає `--help`, незалежно від того, запитуєте ви цілу групу (`sigmaos capture --help`) чи окрему команду (`sigmaos capture screenshot --help`).

### Відкриття меню з термінала

Меню SigmaOS також можна викликати зі скриптів, що зручно для ваших власних прив’язок клавіш. `sigmaos menu` відкриває його в корені, і ви можете одразу перейти до будь-якої точки дерева, назвавши її: `sigmaos menu summon appearance.theme` одразу переходить до вибору теми, `sigmaos menu toggle system` відкриває системне меню й знову закриває його, якщо воно вже відкрите, а `sigmaos menu close` прибирає його.
