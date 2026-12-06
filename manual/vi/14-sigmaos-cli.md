# SigmaOS CLI

SigmaOS thường được điều khiển bằng các phím tắt và menu SigmaOS (`Super + Space`). Nhưng bạn cũng có thể điều khiển nó qua `sigmaos` CLI. Điều này đặc biệt hữu ích khi bạn để một AI agent làm việc cùng mình về tùy chỉnh hoặc cấu hình.

CLI có quyền truy cập vào toàn bộ công cụ nội bộ được dùng cả qua menu lẫn theo các cách khác. Bạn có thể xem mọi thứ có sẵn bằng cách chạy `sigmaos` trong terminal.

Nó trông đại khái như thế này:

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

Để chẩn đoán, hãy chạy trực tiếp `sigmaos-debug --no-sudo --print`. Nó in thông tin chẩn đoán và ghi vào `/tmp/sigmaos-debug.log` mà không nhắc nhập sudo, kể cả trên các lần cài đặt gói mà ở đó `sigmaos debug` có thể thất bại với "Unknown SigmaOS command".

Và bạn có thể đào sâu hơn vào từng nhóm:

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

Mọi lệnh cũng đều nhận `--help`, dù bạn hỏi cả một nhóm (`sigmaos capture --help`) hay một lệnh đơn lẻ (`sigmaos capture screenshot --help`).

### Mở menu từ terminal

Menu SigmaOS cũng có thể điều khiển bằng script, rất tiện cho các keybinding của riêng bạn. `sigmaos menu` mở nó ở cấp gốc, và bạn có thể nhảy thẳng tới bất kỳ điểm nào trong cây bằng cách gọi tên nó: `sigmaos menu summon appearance.theme` đi thẳng tới trình chọn theme, `sigmaos menu toggle system` mở menu hệ thống và đóng nó lại nếu nó đã đang mở, còn `sigmaos menu close` thì cất nó đi.
