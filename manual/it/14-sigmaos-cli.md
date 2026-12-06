# SigmaOS CLI

SigmaOS di solito si controlla tramite le scorciatoie da tastiera e il menu SigmaOS (`Super + Space`). Ma puoi controllarlo anche tramite la CLI `sigmaos`. Questo è particolarmente utile quando un agente IA lavora con te sulla personalizzazione o sulla configurazione.

La CLI ha accesso a tutti gli strumenti interni usati sia tramite il menu sia in altri modi. Puoi vedere tutto ciò che è disponibile eseguendo `sigmaos` nel terminale.

Ha un aspetto simile a questo:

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

Per la diagnostica, esegui direttamente `sigmaos-debug --no-sudo --print`. Stampa le informazioni di diagnostica e scrive `/tmp/sigmaos-debug.log` senza chiedere sudo, anche nelle installazioni da pacchetto in cui `sigmaos debug` può fallire con "Unknown SigmaOS command".

E puoi approfondire ogni gruppo:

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

Anche ogni comando accetta `--help`, sia che tu lo chieda a un intero gruppo (`sigmaos capture --help`) sia a un singolo comando (`sigmaos capture screenshot --help`).

### Aprire il menu dal terminale

Anche il menu SigmaOS è scriptabile, il che è comodo per le tue scorciatoie da tastiera personalizzate. `sigmaos menu` lo apre alla radice, e puoi saltare direttamente a qualsiasi punto dell'albero indicandolo per nome: `sigmaos menu summon appearance.theme` va dritto al selettore del tema, `sigmaos menu toggle system` apre il menu di sistema e lo richiude se è già aperto, e `sigmaos menu close` lo chiude.
