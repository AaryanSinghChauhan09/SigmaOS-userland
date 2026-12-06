# SigmaOS CLI

SigmaOS paprastai valdote sparčiaisiais klavišais ir SigmaOS meniu (`Super + Space`). Tačiau ją galite valdyti ir per `sigmaos` CLI. Tai ypač praverčia, kai kartu su jumis prie tinkinimo ar konfigūravimo dirba AI agentas.

CLI turi prieigą prie visų vidinių įrankių, kurie naudojami ir per meniu, ir kitais būdais. Viską, kas prieinama, galite pamatyti terminale paleidę `sigmaos`.

Atrodo maždaug taip:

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

Diagnostikai `sigmaos-debug --no-sudo --print` paleiskite tiesiogiai. Ji išveda diagnostiką ir įrašo į `/tmp/sigmaos-debug.log` neprašydama sudo, taip pat ir diegiant paketus, kai `sigmaos debug` gali nepavykti su klaida "Unknown SigmaOS command".

Be to, galite gilintis į kiekvieną grupę:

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

Kiekviena komanda taip pat priima `--help`, nesvarbu, ar klausiate visos grupės (`sigmaos capture --help`), ar vienos komandos (`sigmaos capture screenshot --help`).

### Meniu atidarymas iš terminalo

SigmaOS meniu taip pat galima valdyti skriptais, o tai patogu jūsų pačių klavišų susiejimams. `sigmaos menu` atidaro jį nuo šaknies, o įvardinę galite iš karto pereiti į bet kurią medžio vietą: `sigmaos menu summon appearance.theme` nukelia tiesiai į temų pasirinkimą, `sigmaos menu toggle system` atidaro sistemos meniu ir vėl jį uždaro, jei jis jau atidarytas, o `sigmaos menu close` jį paslepia.
