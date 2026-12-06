# SigmaOS CLI

عادةً ما يتم التحكم في SigmaOS من خلال مفاتيح الاختصارات وقائمة SigmaOS (`Super + Space`). ولكن يمكنك أيضًا التحكم فيه من خلال واجهة سطر الأوامر `sigmaos`. وهذا مفيد بشكل خاص عندما تجعل وكيل ذكاء اصطناعي يعمل معك على التخصيص أو الإعداد.

تتمتع واجهة سطر الأوامر بالوصول إلى جميع الأدوات الداخلية المستخدمة سواء عبر القائمة أو بطرق أخرى. ويمكنك رؤية كل ما هو متاح بتشغيل `sigmaos` في الطرفية.

يبدو الأمر على نحو ما كما يلي:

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

للتشخيص، شغّل `sigmaos-debug --no-sudo --print` مباشرةً. فهو يطبع التشخيصات ويكتب `/tmp/sigmaos-debug.log` دون طلب sudo، بما في ذلك في عمليات تثبيت الحزم حيث يمكن أن يفشل `sigmaos debug` مع رسالة "Unknown SigmaOS command".

ويمكنك التعمق أكثر في كل مجموعة:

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

يقبل كل أمر أيضًا `--help`، سواء سألت عن مجموعة كاملة (`sigmaos capture --help`) أو عن أمر واحد (`sigmaos capture screenshot --help`).

### فتح القائمة من الطرفية

قائمة SigmaOS قابلة للبرمجة النصية أيضًا، وهو أمر مفيد لاختصارات لوحة المفاتيح الخاصة بك. يفتحها الأمر `sigmaos menu` عند الجذر، ويمكنك الانتقال مباشرةً إلى أي نقطة في الشجرة بتسميتها: ينتقل `sigmaos menu summon appearance.theme` مباشرةً إلى منتقي السمات، ويفتح `sigmaos menu toggle system` قائمة النظام ويغلقها مرة أخرى إذا كانت مفتوحة بالفعل، ويغلقها `sigmaos menu close`.
