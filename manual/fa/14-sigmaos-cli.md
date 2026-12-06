# SigmaOS CLI

SigmaOS معمولاً از طریق کلیدهای میانبر و منوی SigmaOS ‏(`Super + Space`) کنترل می‌شود. اما می‌توانید آن را از طریق CLI ‏ی `sigmaos` هم کنترل کنید. این موضوع به‌ویژه وقتی مفید است که یک ایجنت هوش مصنوعی را برای کمک در شخصی‌سازی یا پیکربندی کنار خودتان به کار گرفته‌اید.

این CLI به تمام ابزارهای داخلی‌ای دسترسی دارد که هم از طریق منو و هم به روش‌های دیگر استفاده می‌شوند. با اجرای `sigmaos` در ترمینال می‌توانید همه چیزهای موجود را ببینید.

چیزی شبیه به این است:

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

برای عیب‌یابی، `sigmaos-debug --no-sudo --print` را مستقیماً اجرا کنید. این دستور اطلاعات عیب‌یابی را چاپ می‌کند و `/tmp/sigmaos-debug.log` را بدون درخواست sudo می‌نویسد، از جمله روی نصب‌های بسته‌ای که در آن‌ها `sigmaos debug` ممکن است با خطای "Unknown SigmaOS command" شکست بخورد.

و می‌توانید در هر گروه عمیق‌تر هم شوید:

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

هر دستور `--help` هم می‌گیرد، چه از یک گروه کامل بپرسید (`sigmaos capture --help`) و چه از یک دستور منفرد (`sigmaos capture screenshot --help`).

### باز کردن منو از ترمینال

منوی SigmaOS قابل اسکریپت‌نویسی هم هست، که برای میانبرهای صفحه‌کلید خودتان به کار می‌آید. `sigmaos menu` آن را از ریشه باز می‌کند، و می‌توانید با نام بردن از هر نقطه‌ای از درخت، مستقیم سراغ همان‌جا بروید: `sigmaos menu summon appearance.theme` مستقیم به انتخاب‌گر تم می‌رود، `sigmaos menu toggle system` منوی سیستم را باز می‌کند و اگر از قبل باز باشد دوباره آن را می‌بندد، و `sigmaos menu close` آن را کنار می‌گذارد.
