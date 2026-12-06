# SigmaOS CLI

SigmaOS er venjulega stjórnað með flýtilyklunum og SigmaOS-valmyndinni (`Super + Space`). En þú getur líka stjórnað því í gegnum `sigmaos` CLI. Þetta er sérstaklega gagnlegt þegar gervigreindaraðili vinnur með þér að sérstillingum eða uppsetningu.

CLI-ið hefur aðgang að öllum innri verkfærunum sem eru notuð bæði í gegnum valmyndina og annars staðar. Þú getur séð allt sem er í boði með því að keyra `sigmaos` í útstöðinni.

Það lítur einhvern veginn svona út:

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

Til greiningar skaltu keyra `sigmaos-debug --no-sudo --print` beint. Það prentar greiningarupplýsingar og skrifar `/tmp/sigmaos-debug.log` án þess að biðja um sudo, þar á meðal við uppsetningu pakka þar sem `sigmaos debug` getur mistekist með „Unknown SigmaOS command“.

Og þú getur kafað dýpra í hvern hóp:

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

Sérhver skipun tekur líka við `--help`, hvort sem þú spyrð um heilan hóp (`sigmaos capture --help`) eða eina skipun (`sigmaos capture screenshot --help`).

### Að opna valmyndina úr útstöðinni

SigmaOS-valmyndin er líka skriftanleg, sem er handhægt fyrir þínar eigin lyklabindingar. `sigmaos menu` opnar hana við rótina, og þú getur hoppað beint á hvaða punkt sem er í trénu með því að nefna hann: `sigmaos menu summon appearance.theme` fer beint í þemavalið, `sigmaos menu toggle system` opnar kerfisvalmyndina og lokar henni aftur ef hún er þegar opin, og `sigmaos menu close` lokar henni.
