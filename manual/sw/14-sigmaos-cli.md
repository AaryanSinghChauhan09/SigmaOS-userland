# SigmaOS CLI

SigmaOS kwa kawaida hudhibitiwa kupitia hotkeys na menyu ya SigmaOS (`Super + Space`). Lakini unaweza pia kuidhibiti kupitia `sigmaos` CLI. Hii ni muhimu hasa unapokuwa na agent ya AI inayofanya kazi nawe kwenye ubinafsishaji au usanidi.

CLI ina ufikiaji wa zana zote za ndani zinazotumika kupitia menyu na vinginevyo. Unaweza kuona kila kitu kilichopo kwa kuendesha `sigmaos` kwenye terminal.

Inaonekana kama hivi:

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

Kwa uchunguzi, endesha `sigmaos-debug --no-sudo --print` moja kwa moja. Huchapisha uchunguzi na kuandika `/tmp/sigmaos-debug.log` bila kuomba sudo, ikiwa ni pamoja na kwenye usakinishaji wa vifurushi ambapo `sigmaos debug` inaweza kushindwa na "Unknown SigmaOS command".

Na unaweza kuchimba zaidi kwenye kila kikundi:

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

Kila amri pia inakubali `--help`, iwe unauliza kikundi kizima (`sigmaos capture --help`) au amri moja tu (`sigmaos capture screenshot --help`).

### Kufungua menyu kutoka kwenye terminal

Menyu ya SigmaOS pia inaweza kuendeshwa kwa script, jambo ambalo ni muhimu kwa keybindings zako mwenyewe. `sigmaos menu` huifungua kwenye mzizi, na unaweza kuruka moja kwa moja hadi sehemu yoyote ya mti kwa kuitaja: `sigmaos menu summon appearance.theme` huenda moja kwa moja hadi kwenye kichagua mandhari, `sigmaos menu toggle system` hufungua menyu ya mfumo na kuifunga tena ikiwa tayari iko wazi, na `sigmaos menu close` huiweka mbali.
