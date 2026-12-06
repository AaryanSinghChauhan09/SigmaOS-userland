# SigmaOS CLI

Το SigmaOS συνήθως ελέγχεται μέσω των πλήκτρων συντόμευσης και του μενού SigmaOS (`Super + Space`). Μπορείς όμως να το ελέγχεις και μέσω του `sigmaos` CLI. Αυτό είναι ιδιαίτερα χρήσιμο όταν έχεις έναν AI agent να δουλεύει μαζί σου σε προσαρμογές ή ρυθμίσεις.

Το CLI έχει πρόσβαση σε όλα τα εσωτερικά εργαλεία που χρησιμοποιούνται τόσο μέσω του μενού όσο και με άλλους τρόπους. Μπορείς να δεις όλα όσα είναι διαθέσιμα εκτελώντας `sigmaos` στο τερματικό.

Μοιάζει κάπως έτσι:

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

Για διαγνωστικά, εκτέλεσε απευθείας το `sigmaos-debug --no-sudo --print`. Εκτυπώνει διαγνωστικά και γράφει στο `/tmp/sigmaos-debug.log` χωρίς να ζητήσει sudo, ακόμη και σε εγκαταστάσεις πακέτων όπου το `sigmaos debug` μπορεί να αποτύχει με "Unknown SigmaOS command".

Και μπορείς να εμβαθύνεις σε κάθε ομάδα:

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

Κάθε εντολή δέχεται και το `--help`, είτε ρωτήσεις μια ολόκληρη ομάδα (`sigmaos capture --help`) είτε μια μεμονωμένη εντολή (`sigmaos capture screenshot --help`).

### Άνοιγμα του μενού από το τερματικό

Το μενού SigmaOS μπορεί επίσης να ελεγχθεί μέσω script, κάτι που είναι βολικό για τις δικές σου συντομεύσεις πλήκτρων. Το `sigmaos menu` το ανοίγει στη ρίζα, και μπορείς να πας κατευθείαν σε οποιοδήποτε σημείο του δέντρου ονομάζοντάς το: το `sigmaos menu summon appearance.theme` πηγαίνει απευθείας στον επιλογέα θέματος, το `sigmaos menu toggle system` ανοίγει το μενού συστήματος και το ξανακλείνει αν είναι ήδη ανοιχτό, και το `sigmaos menu close` το κλείνει.
