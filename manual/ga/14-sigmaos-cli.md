# SigmaOS CLI

De ghnáth, rialaítear SigmaOS trí na haicearraí méarchláir agus trí roghchlár SigmaOS (`Super + Space`). Ach is féidir leat é a rialú tríd an CLI `sigmaos` freisin. Tá sé seo an-úsáideach go háirithe nuair a bhíonn oibreán AI ag obair in éineacht leat ar shaincheapadh nó ar chumraíocht.

Tá rochtain ag an CLI ar an uirlisiú inmheánach go léir a úsáidtear tríd an roghchlár agus ar bhealaí eile araon. Is féidir leat gach rud atá ar fáil a fheiceáil ach `sigmaos` a rith sa teirminéal.

Tá cuma éigin mar seo air:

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

Le haghaidh diagnóisice, rith `sigmaos-debug --no-sudo --print` go díreach. Priontálann sé diagnóisic agus scríobhann sé `/tmp/sigmaos-debug.log` gan sudo a iarraidh, lena n-áirítear ar shuiteálacha pacáiste ina bhféadfadh `sigmaos debug` teipeadh le "Unknown SigmaOS command".

Agus is féidir leat dul níos doimhne isteach i ngach grúpa:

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

Glacann gach ordú le `--help` freisin, cibé a iarrann tú ar ghrúpa iomlán (`sigmaos capture --help`) nó ar ordú aonair (`sigmaos capture screenshot --help`).

### An roghchlár a oscailt ón teirminéal

Is féidir roghchlár SigmaOS a scriptiú freisin, rud atá áisiúil do do cheangail eochracha féin. Osclaíonn `sigmaos menu` ag an bhfréamh é, agus is féidir leat léim díreach chuig pointe ar bith sa chrann ach é a ainmniú: téann `sigmaos menu summon appearance.theme` díreach chuig an roghnóir téama, osclaíonn `sigmaos menu toggle system` roghchlár an chórais agus dúnann sé arís é má tá sé ar oscailt cheana, agus cuireann `sigmaos menu close` ar shiúl é.
