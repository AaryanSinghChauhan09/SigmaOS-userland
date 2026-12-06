# SigmaOS CLI

בדרך כלל שולטים ב-SigmaOS באמצעות מקשי הקיצור והתפריט של SigmaOS (`Super + Space`). אבל אפשר גם לשלוט בה באמצעות ה-CLI של `sigmaos`. זה מועיל במיוחד כשיש לך סוכן AI שעובד איתך על התאמה אישית או על הגדרות.

ל-CLI יש גישה לכל כלי העבודה הפנימיים שמשמשים גם דרך התפריט וגם בדרכים אחרות. אפשר לראות את כל מה שזמין על ידי הרצת `sigmaos` במסוף.

זה נראה בערך כך:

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

לצורך אבחון, הריצו את `sigmaos-debug --no-sudo --print` ישירות. זה מדפיס מידע אבחוני וכותב את `/tmp/sigmaos-debug.log` מבלי לבקש sudo, כולל בהתקנות של חבילות שבהן `sigmaos debug` עלול להיכשל עם "Unknown SigmaOS command".

ואפשר גם לצלול עמוק יותר לתוך כל קבוצה:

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

כל פקודה מקבלת גם `--help`, בין אם שואלים על קבוצה שלמה (`sigmaos capture --help`) ובין אם על פקודה בודדת (`sigmaos capture screenshot --help`).

### פתיחת התפריט מהמסוף

גם את התפריט של SigmaOS אפשר להפעיל בסקריפט, וזה נוח לקיצורי מקשים משלך. `sigmaos menu` פותח אותו מהשורש, ואפשר לקפוץ ישר לכל נקודה בעץ אם נותנים לה שם: `sigmaos menu summon appearance.theme` מגיע היישר לבורר ערכות הנושא, `sigmaos menu toggle system` פותח את תפריט המערכת וסוגר אותו שוב אם הוא כבר פתוח, ו-`sigmaos menu close` מסגיר אותו.
