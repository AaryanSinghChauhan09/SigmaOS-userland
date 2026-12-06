# SigmaOS CLI

SigmaOS se obvykle ovládá pomocí klávesových zkratek a SigmaOS menu (`Super + Space`). Můžete je ale ovládat i prostřednictvím `sigmaos` CLI. To je obzvlášť užitečné, když s vámi na přizpůsobení nebo konfiguraci pracuje AI agent.

CLI má přístup ke všem interním nástrojům, které se používají jak přes menu, tak i jinak. Vše, co je k dispozici, uvidíte po spuštění `sigmaos` v terminálu.

Vypadá to nějak takto:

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

Pro diagnostiku spusťte přímo `sigmaos-debug --no-sudo --print`. Vypíše diagnostiku a zapíše `/tmp/sigmaos-debug.log` bez výzvy k sudo, a to i u instalací balíčků, kde `sigmaos debug` může selhat s chybou "Unknown SigmaOS command".

A u každé skupiny můžete jít ještě hlouběji:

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

Každý příkaz také přijímá `--help`, ať už se ptáte na celou skupinu (`sigmaos capture --help`), nebo na jeden příkaz (`sigmaos capture screenshot --help`).

### Otevření menu z terminálu

SigmaOS menu lze také skriptovat, což se hodí pro vaše vlastní klávesové zkratky. `sigmaos menu` je otevře v kořenu a můžete skočit přímo na libovolné místo ve stromu tím, že je pojmenujete: `sigmaos menu summon appearance.theme` přejde přímo do výběru motivu, `sigmaos menu toggle system` otevře systémové menu a znovu je zavře, pokud už je otevřené, a `sigmaos menu close` je schová.
