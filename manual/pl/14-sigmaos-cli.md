# SigmaOS CLI

SigmaOS zwykle steruje się za pomocą skrótów klawiszowych i menu SigmaOS (`Super + Space`). Ale możesz nim sterować również za pomocą CLI `sigmaos`. Jest to szczególnie pomocne, gdy współpracujesz z agentem AI przy dostosowywaniu lub konfiguracji.

CLI ma dostęp do wszystkich wewnętrznych narzędzi, które są używane zarówno za pośrednictwem menu, jak i w inny sposób. Możesz zobaczyć wszystko, co jest dostępne, uruchamiając `sigmaos` w terminalu.

Wygląda to mniej więcej tak:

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

W celu diagnostyki uruchom bezpośrednio `sigmaos-debug --no-sudo --print`. Wypisuje on informacje diagnostyczne i zapisuje `/tmp/sigmaos-debug.log` bez pytania o sudo, również w przypadku instalacji z pakietów, w których `sigmaos debug` może zakończyć się błędem "Unknown SigmaOS command".

Możesz też zagłębić się w każdą grupę:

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

Każde polecenie również przyjmuje `--help`, niezależnie od tego, czy zapytasz o całą grupę (`sigmaos capture --help`), czy o pojedyncze polecenie (`sigmaos capture screenshot --help`).

### Otwieranie menu z terminala

Menu SigmaOS również da się skryptować, co przydaje się przy własnych przypisaniach klawiszy. `sigmaos menu` otwiera je na poziomie głównym, a możesz przejść bezpośrednio do dowolnego miejsca w drzewie, podając jego nazwę: `sigmaos menu summon appearance.theme` przechodzi od razu do wyboru motywu, `sigmaos menu toggle system` otwiera menu systemowe i zamyka je ponownie, jeśli jest już otwarte, a `sigmaos menu close` je chowa.
