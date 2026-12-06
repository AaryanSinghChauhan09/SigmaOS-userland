# SigmaOS CLI

Az SigmaOS általában gyorsbillentyűkkel és az SigmaOS menüvel (`Super + Space`) vezérelhető. De az `sigmaos` CLI-n keresztül is vezérelheted. Ez különösen hasznos, ha egy AI agent dolgozik veled a testreszabáson vagy a konfiguráción.

A CLI hozzáfér minden belső eszközhöz, amelyet a menün keresztül és egyéb módon is használnak. Minden elérhető lehetőséget megnézhetsz, ha lefuttatod az `sigmaos` parancsot a terminálban.

Valahogy így néz ki:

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

Diagnosztikához futtasd közvetlenül az `sigmaos-debug --no-sudo --print` parancsot. Kiírja a diagnosztikát, és sudo kérése nélkül beírja a `/tmp/sigmaos-debug.log` fájlba, olyan csomagtelepítéseknél is, ahol az `sigmaos debug` az "Unknown SigmaOS command" hibával meghiúsulhat.

És minden csoportot részletesebben is megnézhetsz:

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

Minden parancs elfogadja a `--help` kapcsolót is, akár egy egész csoportról (`sigmaos capture --help`), akár egyetlen parancsról (`sigmaos capture screenshot --help`) kérdezel.

### A menü megnyitása a terminálból

Az SigmaOS menü szkriptelhető is, ami jól jön a saját billentyűparancsaidhoz. Az `sigmaos menu` a gyökérnél nyitja meg, és a fa bármely pontjára közvetlenül odaugorhatsz, ha megnevezed: az `sigmaos menu summon appearance.theme` egyenesen a témaválasztóhoz visz, az `sigmaos menu toggle system` megnyitja a rendszermenüt, és újra bezárja, ha már nyitva van, az `sigmaos menu close` pedig eltünteti.
