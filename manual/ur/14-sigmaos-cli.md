# SigmaOS CLI

SigmaOS ko aam tor par hotkeys aur SigmaOS menu (`Super + Space`) ke zariye control kiya jata hai. Lekin aap ise `sigmaos` CLI ke zariye bhi control kar sakte hain. Yeh khaas tor par us waqt madadgar hota hai jab aap kisi AI agent ko apne saath customization ya configuration par kaam karwa rahe hon.

CLI ke paas us tamam internal tooling tak rasai hai jo menu aur deegar zariye istemal hoti hai. Aap terminal mein `sigmaos` chala kar sab kuch dekh sakte hain jo dastiyab hai.

Yeh kuch is tarah dikhta hai:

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

Tashkhees ke liye, seedha `sigmaos-debug --no-sudo --print` chalayen. Yeh diagnostics print karta hai aur sudo ka istefsar kiye baghair `/tmp/sigmaos-debug.log` mein likhta hai, in package installs par bhi jahan `sigmaos debug` "Unknown SigmaOS command" ke saath nakam ho sakta hai.

Aur aap har group ki mazid teh mein bhi ja sakte hain:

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

Har command `--help` bhi leti hai, khawah aap kisi poore group (`sigmaos capture --help`) se poochein ya sirf ek command (`sigmaos capture screenshot --help`) se.

### Terminal se menu kholna

SigmaOS menu scriptable bhi hai, jo aapki apni keybindings ke liye kaar-aamad hai. `sigmaos menu` ise root par kholta hai, aur aap is ka naam bata kar tree mein kisi bhi nuqte par seedha pohanch sakte hain: `sigmaos menu summon appearance.theme` seedha theme picker par le jata hai, `sigmaos menu toggle system` system menu kholta hai, aur agar woh pehle se khula ho to use dobara band kar deta hai, aur `sigmaos menu close` ise wahan se hata deta hai.
