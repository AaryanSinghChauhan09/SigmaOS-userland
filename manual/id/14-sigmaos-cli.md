# SigmaOS CLI

SigmaOS biasanya dikendalikan lewat hotkey dan menu SigmaOS (`Super + Space`). Tapi kamu juga bisa mengendalikannya lewat CLI `sigmaos`. Ini sangat membantu saat kamu meminta agent AI bekerja bersamamu dalam kustomisasi atau konfigurasi.

CLI ini punya akses ke semua perkakas internal yang digunakan baik lewat menu maupun cara lain. Kamu bisa melihat semua yang tersedia dengan menjalankan `sigmaos` di terminal.

Tampilannya kurang lebih seperti ini:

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

Untuk diagnostik, jalankan `sigmaos-debug --no-sudo --print` secara langsung. Perintah ini mencetak diagnostik dan menulis `/tmp/sigmaos-debug.log` tanpa meminta sudo, termasuk pada instalasi paket di mana `sigmaos debug` bisa gagal dengan "Unknown SigmaOS command".

Dan kamu bisa menyelami setiap grup lebih dalam:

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

Setiap perintah juga menerima `--help`, baik saat kamu menanyakan satu grup utuh (`sigmaos capture --help`) maupun satu perintah tunggal (`sigmaos capture screenshot --help`).

### Membuka menu dari terminal

Menu SigmaOS juga bisa diskrip, yang berguna untuk keybinding kamu sendiri. `sigmaos menu` membukanya di root, dan kamu bisa langsung melompat ke titik mana pun dalam pohonnya dengan menyebut namanya: `sigmaos menu summon appearance.theme` langsung menuju ke pemilih tema, `sigmaos menu toggle system` membuka menu sistem dan menutupnya lagi jika sudah terbuka, dan `sigmaos menu close` menyingkirkannya.
