# SigmaOS CLI

SigmaOSt juhitakse tavaliselt kiirklahvide ja SigmaOS menüü (`Super + Space`) kaudu. Aga seda saab juhtida ka `sigmaos` CLI kaudu. See on eriti abiks siis, kui lased AI agendil endaga koos kohandusi või seadistusi teha.

CLI-l on juurdepääs kõigile sisemistele tööriistadele, mida kasutatakse nii menüü kaudu kui ka muul viisil. Kõike saadaolevat näed, kui käivitad terminalis `sigmaos`.

See näeb välja umbes nii:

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

Diagnostika jaoks käivita otse `sigmaos-debug --no-sudo --print`. See prindib diagnostika ja kirjutab `/tmp/sigmaos-debug.log` ilma sudo parooli küsimata, ka pakettide installide puhul, kus `sigmaos debug` võib nurjuda veaga "Unknown SigmaOS command".

Ja iga rühma saad lähemalt uurida:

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

Iga käsk võtab ka `--help`, olgu selleks terve rühm (`sigmaos capture --help`) või üksikkäsk (`sigmaos capture screenshot --help`).

### Menüü avamine terminalist

SigmaOS menüü on samuti skriptitav, mis on mugav oma kiirklahvide jaoks. `sigmaos menu` avab selle juurest ja sa saad hüpata otse ükskõik millisesse puu punkti, nimetades selle: `sigmaos menu summon appearance.theme` läheb otse teemavalijasse, `sigmaos menu toggle system` avab süsteemimenüü ja sulgeb selle uuesti, kui see on juba lahti, ning `sigmaos menu close` paneb selle ära.
