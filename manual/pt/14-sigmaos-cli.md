# SigmaOS CLI

O SigmaOS é normalmente controlado através das teclas de atalho e do menu SigmaOS (`Super + Space`). Mas também é possível controlá-lo através da CLI `sigmaos`. Isto é particularmente útil quando tem um agente de IA a trabalhar consigo na personalização ou na configuração.

A CLI tem acesso a todas as ferramentas internas que são utilizadas tanto através do menu como de outras formas. Pode ver tudo o que está disponível ao executar `sigmaos` no terminal.

Tem um aspeto semelhante a este:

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

Para diagnóstico, execute diretamente `sigmaos-debug --no-sudo --print`. Imprime o diagnóstico e escreve `/tmp/sigmaos-debug.log` sem pedir sudo, incluindo em instalações de pacotes em que `sigmaos debug` pode falhar com "Unknown SigmaOS command".

E pode aprofundar cada grupo:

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

Todos os comandos também aceitam `--help`, quer pergunte a um grupo inteiro (`sigmaos capture --help`) quer a um único comando (`sigmaos capture screenshot --help`).

### Abrir o menu a partir do terminal

O menu SigmaOS também pode ser controlado por script, o que é útil para os seus próprios atalhos de teclado. `sigmaos menu` abre-o na raiz, e pode saltar diretamente para qualquer ponto da árvore ao nomeá-lo: `sigmaos menu summon appearance.theme` vai diretamente para o seletor de temas, `sigmaos menu toggle system` abre o menu do sistema e volta a fechá-lo se já estiver aberto, e `sigmaos menu close` fecha-o.
