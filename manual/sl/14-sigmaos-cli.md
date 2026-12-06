# SigmaOS CLI

SigmaOS se običajno upravlja z bližnjičnimi tipkami in menijem SigmaOS (`Super + Space`). Upravljate pa ga lahko tudi prek CLI `sigmaos`. To je še posebej priročno, kadar pri prilagajanju ali konfiguriranju sodelujete z agentom umetne inteligence.

CLI ima dostop do vseh notranjih orodij, ki se uporabljajo tako prek menija kot tudi drugače. Vse, kar je na voljo, si lahko ogledate tako, da v terminalu zaženete `sigmaos`.

Videti je približno takole:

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

Za diagnostiko neposredno zaženite `sigmaos-debug --no-sudo --print`. Izpiše diagnostiko in zapiše `/tmp/sigmaos-debug.log`, ne da bi zahteval sudo, tudi pri namestitvah paketov, pri katerih lahko `sigmaos debug` odpove s sporočilom "Unknown SigmaOS command".

V vsako skupino pa se lahko poglobite še bolj:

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

Vsak ukaz sprejme tudi `--help`, ne glede na to, ali vprašate celotno skupino (`sigmaos capture --help`) ali en sam ukaz (`sigmaos capture screenshot --help`).

### Odpiranje menija iz terminala

Meni SigmaOS je mogoče upravljati tudi s skriptami, kar pride prav pri vaših lastnih vezavah tipk. `sigmaos menu` ga odpre v korenu, neposredno na katero koli točko v drevesu pa lahko skočite tako, da jo poimenujete: `sigmaos menu summon appearance.theme` vas pripelje naravnost do izbirnika tem, `sigmaos menu toggle system` odpre sistemski meni in ga znova zapre, če je že odprt, `sigmaos menu close` pa ga pospravi.
