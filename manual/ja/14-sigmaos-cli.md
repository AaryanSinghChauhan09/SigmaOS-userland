# SigmaOS CLI

SigmaOS は通常、ホットキーと SigmaOS メニュー（`Super + Space`）で操作します。しかし、`sigmaos` CLI から操作することもできます。これは、AI エージェントにカスタマイズや設定を手伝ってもらっているときに特に便利です。

CLI からは、メニュー経由でもそれ以外でも使われる内部ツールのすべてにアクセスできます。ターミナルで `sigmaos` を実行すれば、利用できるものすべてを確認できます。

だいたい次のような感じです：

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

診断を行うには、`sigmaos-debug --no-sudo --print` を直接実行してください。sudo を求めることなく診断結果を表示し、`/tmp/sigmaos-debug.log` に書き込みます。パッケージのインストール時など、`sigmaos debug` が "Unknown SigmaOS command" で失敗する場合でも使えます。

どのグループについても、さらに深く掘り下げることができます：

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

どのコマンドも `--help` に対応しています。グループ全体に対してでも（`sigmaos capture --help`）、単体のコマンドに対してでも（`sigmaos capture screenshot --help`）使えます。

### ターミナルからメニューを開く

SigmaOS メニューはスクリプトからも操作できるので、独自のキーバインドに組み込むときに便利です。`sigmaos menu` でルートから開け、名前を指定すればツリー内の任意の場所へ直接ジャンプできます：`sigmaos menu summon appearance.theme` ならテーマピッカーへ直行し、`sigmaos menu toggle system` ならシステムメニューを開き、すでに開いている場合は閉じます。そして `sigmaos menu close` でしまうことができます。
