# SigmaOS CLI

SigmaOS wird normalerweise über die Hotkeys und das SigmaOS-Menü (`Super + Space`) gesteuert. Du kannst es aber auch über die `sigmaos` CLI steuern. Das ist besonders hilfreich, wenn ein KI-Agent mit dir an Anpassungen oder an der Konfiguration arbeitet.

Die CLI hat Zugriff auf alle internen Tools, die sowohl über das Menü als auch anderweitig verwendet werden. Alles, was verfügbar ist, siehst du, wenn du `sigmaos` im Terminal ausführst.

So sieht das ungefähr aus:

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

Zur Diagnose führst du direkt `sigmaos-debug --no-sudo --print` aus. Es gibt Diagnosen aus und schreibt `/tmp/sigmaos-debug.log`, ohne nach sudo zu fragen, auch bei Paketinstallationen, bei denen `sigmaos debug` mit "Unknown SigmaOS command" fehlschlagen kann.

Und du kannst bei jeder Gruppe tiefer einsteigen:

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

Jeder Befehl akzeptiert auch `--help`, egal ob du eine ganze Gruppe abfragst (`sigmaos capture --help`) oder einen einzelnen Befehl (`sigmaos capture screenshot --help`).

### Das Menü vom Terminal aus öffnen

Das SigmaOS-Menü ist ebenfalls skriptbar, was für deine eigenen Tastenkombinationen praktisch ist. `sigmaos menu` öffnet es an der Wurzel, und du kannst direkt zu jedem Punkt im Baum springen, indem du ihn benennst: `sigmaos menu summon appearance.theme` führt direkt zur Theme-Auswahl, `sigmaos menu toggle system` öffnet das Systemmenü und schließt es wieder, wenn es bereits geöffnet ist, und `sigmaos menu close` schließt es.
