# SigmaOS CLI

SigmaOS parasti kontrolē ar karstajiem taustiņiem un SigmaOS izvēlni (`Super + Space`). Bet to var kontrolēt arī ar `sigmaos` CLI. Tas ir īpaši noderīgi, kad kopā ar tevi pie pielāgošanas vai konfigurēšanas strādā AI aģents.

CLI ir piekļuve visiem iekšējiem rīkiem, ko izmanto gan caur izvēlni, gan citādi. Visu pieejamo vari apskatīt, terminālī palaižot `sigmaos`.

Tas izskatās aptuveni šādi:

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

Diagnostikai palaid `sigmaos-debug --no-sudo --print` tieši. Tas izdrukā diagnostiku un ieraksta `/tmp/sigmaos-debug.log`, neprasot sudo, tostarp pakotņu instalēšanas gadījumos, kur `sigmaos debug` var neizdoties ar "Unknown SigmaOS command".

Un katrā grupā vari iedziļināties sīkāk:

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

Katrai komandai ir arī `--help`, neatkarīgi no tā, vai jautā visai grupai (`sigmaos capture --help`) vai vienai komandai (`sigmaos capture screenshot --help`).

### Izvēlnes atvēršana no termināļa

SigmaOS izvēlni var arī skriptot, kas noder taviem paša taustiņu saīsinājumiem. `sigmaos menu` to atver saknē, un vari pāriet tieši uz jebkuru vietu kokā, to nosaucot: `sigmaos menu summon appearance.theme` aizved tieši uz motīvu atlasītāju, `sigmaos menu toggle system` atver sistēmas izvēlni un aizver to atkal, ja tā jau ir atvērta, un `sigmaos menu close` to aizver.
