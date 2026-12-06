# SigmaOS CLI

SigmaOS se contrôle habituellement via les raccourcis clavier et le menu SigmaOS (`Super + Space`). Mais vous pouvez aussi le contrôler via la CLI `sigmaos`. C'est particulièrement utile quand vous faites travailler un agent IA avec vous sur la personnalisation ou la configuration.

La CLI a accès à tous les outils internes qui sont utilisés à la fois via le menu et autrement. Vous pouvez voir tout ce qui est disponible en exécutant `sigmaos` dans le terminal.

Cela ressemble à quelque chose comme ceci :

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

Pour les diagnostics, exécutez directement `sigmaos-debug --no-sudo --print`. Il affiche les diagnostics et écrit `/tmp/sigmaos-debug.log` sans demander sudo, y compris sur les installations de paquets où `sigmaos debug` peut échouer avec "Unknown SigmaOS command".

Et vous pouvez explorer chaque groupe plus en profondeur :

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

Chaque commande accepte aussi `--help`, que vous interrogiez un groupe entier (`sigmaos capture --help`) ou une seule commande (`sigmaos capture screenshot --help`).

### Ouvrir le menu depuis le terminal

Le menu SigmaOS est également scriptable, ce qui est pratique pour vos propres raccourcis clavier. `sigmaos menu` l'ouvre à la racine, et vous pouvez sauter directement à n'importe quel point de l'arborescence en le nommant : `sigmaos menu summon appearance.theme` va directement au sélecteur de thème, `sigmaos menu toggle system` ouvre le menu système et le referme s'il est déjà affiché, et `sigmaos menu close` le fait disparaître.
