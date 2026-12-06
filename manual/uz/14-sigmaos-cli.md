# SigmaOS CLI

SigmaOS odatda tezkor tugmalar va SigmaOS menyusi (`Super + Space`) orqali boshqariladi. Lekin uni `sigmaos` CLI orqali ham boshqarishingiz mumkin. Bu, ayniqsa, moslashtirish yoki konfiguratsiya ustida AI agent bilan birga ishlayotganingizda juda qo'l keladi.

CLI menyu orqali ham, boshqa yo'llar bilan ham ishlatiladigan barcha ichki vositalarga kira oladi. Mavjud hamma narsani terminalda `sigmaos` ni ishga tushirib ko'rishingiz mumkin.

U taxminan shunday ko'rinadi:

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

Diagnostika uchun to'g'ridan-to'g'ri `sigmaos-debug --no-sudo --print` ni ishga tushiring. U sudo so'ramasdan diagnostikani chop etadi va `/tmp/sigmaos-debug.log` ga yozadi, jumladan `sigmaos debug` "Unknown SigmaOS command" xatosi bilan muvaffaqiyatsiz bo'lishi mumkin bo'lgan paket o'rnatishlarida ham.

Va har bir guruhga chuqurroq kirishingiz ham mumkin:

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

Har bir buyruq `--help` ni ham qabul qiladi, xoh butun guruhni so'rang (`sigmaos capture --help`), xoh bitta buyruqni (`sigmaos capture screenshot --help`).

### Menyuni terminaldan ochish

SigmaOS menyusini skript orqali ham boshqarish mumkin, bu o'zingizning tugma birikmalaringiz uchun qulay. `sigmaos menu` uni ildizdan ochadi, nomini aytish orqali esa daraxtning istalgan nuqtasiga to'g'ridan-to'g'ri sakrashingiz mumkin: `sigmaos menu summon appearance.theme` to'g'ridan-to'g'ri mavzu tanlagichga o'tadi, `sigmaos menu toggle system` tizim menyusini ochadi va agar u allaqachon ochiq bo'lsa, uni yana yopadi, `sigmaos menu close` esa uni yopib qo'yadi.
