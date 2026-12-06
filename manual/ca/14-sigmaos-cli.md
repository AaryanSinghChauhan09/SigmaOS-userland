# SigmaOS CLI

SigmaOS se sol controlar amb les tecles d'accés ràpid i el menú d'SigmaOS (`Super + Space`). Però també el pots controlar amb la CLI `sigmaos`. Això és especialment útil quan tens un agent d'IA treballant amb tu en la personalització o la configuració.

La CLI té accés a totes les eines internes que s'utilitzen tant des del menú com d'altres maneres. Pots veure tot el que hi ha disponible executant `sigmaos` al terminal.

És més o menys així:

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

Per a diagnòstics, executa `sigmaos-debug --no-sudo --print` directament. Imprimeix els diagnòstics i escriu `/tmp/sigmaos-debug.log` sense demanar sudo, també en instal·lacions de paquets on `sigmaos debug` pot fallar amb "Unknown SigmaOS command".

I pots aprofundir en cada grup:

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

Cada ordre també accepta `--help`, tant si preguntes per un grup sencer (`sigmaos capture --help`) com per una sola ordre (`sigmaos capture screenshot --help`).

### Obrir el menú des del terminal

El menú d'SigmaOS també es pot controlar amb scripts, cosa que va molt bé per a les teves pròpies assignacions de tecles. `sigmaos menu` l'obre a l'arrel, i pots saltar directament a qualsevol punt de l'arbre anomenant-lo: `sigmaos menu summon appearance.theme` va directe al selector de temes, `sigmaos menu toggle system` obre el menú del sistema i el torna a tancar si ja és obert, i `sigmaos menu close` el tanca.
