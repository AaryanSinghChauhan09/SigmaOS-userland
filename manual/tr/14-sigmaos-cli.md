# SigmaOS CLI

SigmaOS genellikle kısayol tuşları ve SigmaOS menüsü (`Super + Space`) üzerinden kontrol edilir. Ancak bunu `sigmaos` CLI üzerinden de kontrol edebilirsiniz. Bu, özellikle bir AI agent ile birlikte özelleştirme veya yapılandırma üzerinde çalışırken çok işe yarar.

CLI, hem menü üzerinden hem de başka yollarla kullanılan tüm dahili araçlara erişebilir. Mevcut her şeyi terminalde `sigmaos` çalıştırarak görebilirsiniz.

Görünümü şuna benzer:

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

Tanılama için doğrudan `sigmaos-debug --no-sudo --print` çalıştırın. Bu komut tanılama bilgilerini yazdırır ve sudo istemeden `/tmp/sigmaos-debug.log` dosyasını yazar; buna, `sigmaos debug` komutunun "Unknown SigmaOS command" hatasıyla başarısız olabildiği paket kurulumları da dahildir.

Her grupta daha derine de inebilirsiniz:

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

Her komut `--help` de kabul eder; ister tüm bir grup (`sigmaos capture --help`) ister tek bir komut (`sigmaos capture screenshot --help`) olsun.

### Menüyü terminalden açma

SigmaOS menüsü de betiklenebilir ve bu, kendi tuş atamalarınız için kullanışlıdır. `sigmaos menu` menüyü kök düzeyde açar ve adını vererek ağacın herhangi bir noktasına doğrudan atlayabilirsiniz: `sigmaos menu summon appearance.theme` doğrudan tema seçiciye gider, `sigmaos menu toggle system` sistem menüsünü açar ve zaten açıksa tekrar kapatır, `sigmaos menu close` ise menüyü ortadan kaldırır.
