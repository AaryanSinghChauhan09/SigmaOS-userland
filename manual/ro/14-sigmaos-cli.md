# SigmaOS CLI

SigmaOS este de obicei controlat prin tastele rapide și prin meniul SigmaOS (`Super + Space`). Dar îl poți controla și prin interfața de linie de comandă `sigmaos`. Acest lucru este deosebit de util atunci când ai un agent AI care lucrează cu tine la personalizare sau configurare.

Interfața de linie de comandă are acces la toate instrumentele interne folosite atât prin meniu, cât și în alte moduri. Poți vedea tot ce este disponibil rulând `sigmaos` în terminal.

Arată cam așa:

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

Pentru diagnosticare, rulează direct `sigmaos-debug --no-sudo --print`. Acesta afișează informațiile de diagnosticare și scrie `/tmp/sigmaos-debug.log` fără să ceară sudo, inclusiv în cazul instalărilor din pachete unde `sigmaos debug` poate eșua cu "Unknown SigmaOS command".

Și poți aprofunda fiecare grup:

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

Fiecare comandă acceptă și `--help`, fie că întrebi despre un grup întreg (`sigmaos capture --help`), fie despre o singură comandă (`sigmaos capture screenshot --help`).

### Deschiderea meniului din terminal

Meniul SigmaOS poate fi folosit și în scripturi, ceea ce este util pentru propriile tale combinații de taste. `sigmaos menu` îl deschide la rădăcină și poți sări direct la orice punct din arbore numindu-l: `sigmaos menu summon appearance.theme` te duce direct la selectorul de teme, `sigmaos menu toggle system` deschide meniul de sistem și îl închide din nou dacă este deja deschis, iar `sigmaos menu close` îl pune deoparte.
