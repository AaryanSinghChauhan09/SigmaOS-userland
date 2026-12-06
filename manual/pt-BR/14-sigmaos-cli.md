# SigmaOS CLI

O SigmaOS geralmente é controlado pelas teclas de atalho e pelo menu do SigmaOS (`Super + Space`). Mas você também pode controlá-lo pela CLI `sigmaos`. Isso é especialmente útil quando você tem um agente de IA trabalhando com você em personalização ou configuração.

A CLI tem acesso a todas as ferramentas internas usadas tanto pelo menu quanto de outras formas. Você pode ver tudo o que está disponível executando `sigmaos` no terminal.

É mais ou menos assim:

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

Para diagnóstico, execute `sigmaos-debug --no-sudo --print` diretamente. Ele imprime o diagnóstico e grava `/tmp/sigmaos-debug.log` sem pedir sudo, inclusive em instalações de pacotes em que `sigmaos debug` pode falhar com "Unknown SigmaOS command".

E você pode se aprofundar em cada grupo:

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

Todo comando também aceita `--help`, seja consultando um grupo inteiro (`sigmaos capture --help`) ou um único comando (`sigmaos capture screenshot --help`).

### Abrindo o menu pelo terminal

O menu do SigmaOS também pode ser usado em scripts, o que é útil para seus próprios atalhos de teclado. `sigmaos menu` abre o menu na raiz, e você pode ir direto a qualquer ponto da árvore nomeando-o: `sigmaos menu summon appearance.theme` vai direto ao seletor de temas, `sigmaos menu toggle system` abre o menu do sistema e o fecha novamente se ele já estiver aberto, e `sigmaos menu close` o fecha.
