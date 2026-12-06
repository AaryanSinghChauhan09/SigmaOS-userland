# SigmaOS CLI

SigmaOS 通常通过热键和 SigmaOS 菜单（`Super + Space`）来操控。但你也可以通过 `sigmaos` CLI 来操控它。当你让 AI agent 陪你一起做自定义或配置时，这一点尤其有用。

CLI 可以访问菜单及其他地方所用的全部内部工具。在终端里运行 `sigmaos`，就能看到所有可用的东西。

它看起来大概是这样：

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

要做诊断，直接运行 `sigmaos-debug --no-sudo --print`。它会打印诊断信息，并写入 `/tmp/sigmaos-debug.log`，不会提示输入 sudo，包括在软件包安装过程中也是如此；在那种情况下，`sigmaos debug` 可能会以 "Unknown SigmaOS command" 失败。

你还可以深入查看每个分组：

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

每个命令也都支持 `--help`，无论你问的是整个分组（`sigmaos capture --help`），还是单个命令（`sigmaos capture screenshot --help`）。

### 从终端打开菜单

SigmaOS 菜单同样可以脚本化，这对你自己的键绑定很方便。`sigmaos menu` 会在根层级打开它，你也可以直接跳到树中的任意位置，只要点名即可：`sigmaos menu summon appearance.theme` 会直达主题选择器，`sigmaos menu toggle system` 会打开系统菜单，如果它已经打开则再关闭它，而 `sigmaos menu close` 则会把它收起来。
