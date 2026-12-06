# SigmaOS CLI

SigmaOS biasanya dikawal melalui kekunci pintas dan menu SigmaOS (`Super + Space`). Tetapi anda juga boleh mengawalnya melalui CLI `sigmaos`. Ini amat berguna apabila anda membiarkan ejen AI bekerjasama dengan anda dalam penyesuaian atau konfigurasi.

CLI ini mempunyai akses kepada semua perkakas dalaman yang digunakan melalui menu dan juga sebaliknya. Anda boleh melihat semua yang tersedia dengan menjalankan `sigmaos` di terminal.

Rupanya lebih kurang seperti ini:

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

Untuk diagnostik, jalankan `sigmaos-debug --no-sudo --print` secara terus. Ia mencetak diagnostik dan menulis `/tmp/sigmaos-debug.log` tanpa meminta sudo, termasuk pada pemasangan pakej di mana `sigmaos debug` boleh gagal dengan "Unknown SigmaOS command".

Dan anda boleh mendalami setiap kumpulan:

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

Setiap arahan juga menerima `--help`, sama ada anda bertanya kepada keseluruhan kumpulan (`sigmaos capture --help`) atau satu arahan sahaja (`sigmaos capture screenshot --help`).

### Membuka menu dari terminal

Menu SigmaOS juga boleh diskrip, yang berguna untuk ikatan kekunci anda sendiri. `sigmaos menu` membukanya di peringkat akar, dan anda boleh terus melompat ke mana-mana titik dalam pepohon dengan menamakannya: `sigmaos menu summon appearance.theme` terus pergi ke pemilih tema, `sigmaos menu toggle system` membuka menu sistem dan menutupnya semula jika ia sudah terbuka, dan `sigmaos menu close` menutupnya.
