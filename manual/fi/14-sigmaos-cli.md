# SigmaOS CLI

SigmaOSa ohjataan yleensä pikanäppäimillä ja SigmaOS-valikolla (`Super + Space`). Mutta sitä voi ohjata myös `sigmaos` CLI:n kautta. Tämä on erityisen kätevää, kun annat tekoälyagentin työskennellä kanssasi räätälöinnin tai määrityksen parissa.

CLI:llä on pääsy kaikkiin sisäisiin työkaluihin, joita käytetään sekä valikon kautta että muuten. Näet kaiken tarjolla olevan suorittamalla `sigmaos` terminaalissa.

Se näyttää suunnilleen tältä:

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

Diagnostiikkaa varten suorita suoraan `sigmaos-debug --no-sudo --print`. Se tulostaa diagnostiikan ja kirjoittaa tiedostoon `/tmp/sigmaos-debug.log` kysymättä sudoa, myös pakettien asennuksissa, joissa `sigmaos debug` voi epäonnistua viestillä "Unknown SigmaOS command".

Ja jokaiseen ryhmään voi sukeltaa syvemmälle:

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

Jokainen komento ottaa myös `--help`-valitsimen, kysyitpä sitä koko ryhmältä (`sigmaos capture --help`) tai yksittäiseltä komennolta (`sigmaos capture screenshot --help`).

### Valikon avaaminen terminaalista

SigmaOS-valikko on myös skriptattavissa, mikä on kätevää omia näppäinsidoksiasi varten. `sigmaos menu` avaa sen juuresta, ja voit hypätä suoraan mihin tahansa puun kohtaan nimeämällä sen: `sigmaos menu summon appearance.theme` siirtyy suoraan teemanvalitsimeen, `sigmaos menu toggle system` avaa järjestelmävalikon ja sulkee sen uudelleen, jos se on jo auki, ja `sigmaos menu close` sulkee sen pois näkyvistä.
