# SigmaOS CLI

SigmaOS se obično kontrolira putem tipkovničkih prečaca i SigmaOS izbornika (`Super + Space`). Ali njime možete upravljati i putem `sigmaos` CLI-ja. To je posebno korisno kada s AI agentom radite na prilagodbi ili konfiguraciji.

CLI ima pristup svim internim alatima koji se koriste i putem izbornika i na druge načine. Sve što je dostupno možete vidjeti pokretanjem `sigmaos` u terminalu.

Izgleda otprilike ovako:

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

Za dijagnostiku izravno pokrenite `sigmaos-debug --no-sudo --print`. Ispisuje dijagnostiku i zapisuje `/tmp/sigmaos-debug.log` bez traženja sudo ovlaštenja, uključujući i kod instalacija paketa kod kojih `sigmaos debug` može zatajiti s porukom "Unknown SigmaOS command".

A možete i dublje zaroniti u svaku skupinu:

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

Svaka naredba također prihvaća `--help`, bilo da pitate cijelu skupinu (`sigmaos capture --help`) ili jednu naredbu (`sigmaos capture screenshot --help`).

### Otvaranje izbornika iz terminala

SigmaOS izbornik moguće je i skriptirati, što je zgodno za vaše vlastite tipkovničke prečace. `sigmaos menu` otvara ga u korijenu, a možete i skočiti izravno na bilo koju točku u stablu navođenjem njezina naziva: `sigmaos menu summon appearance.theme` ide izravno na birač tema, `sigmaos menu toggle system` otvara izbornik sustava i ponovno ga zatvara ako je već otvoren, a `sigmaos menu close` ga sklanja.
