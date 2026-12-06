# SigmaOS CLI

โดยปกติ SigmaOS จะควบคุมผ่านปุ่มลัดและเมนู SigmaOS (`Super + Space`) แต่คุณก็ควบคุมมันผ่าน CLI ของ `sigmaos` ได้เช่นกัน วิธีนี้มีประโยชน์เป็นพิเศษตอนที่คุณให้เอเจนต์ AI ทำงานร่วมกับคุณเพื่อปรับแต่งหรือตั้งค่าต่าง ๆ

CLI นี้เข้าถึงเครื่องมือภายในทั้งหมดที่ใช้ทั้งผ่านเมนูและช่องทางอื่น ๆ ได้ คุณดูทุกอย่างที่มีให้ใช้ได้ด้วยการรัน `sigmaos` ในเทอร์มินัล

หน้าตาจะประมาณนี้:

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

สำหรับการวินิจฉัยปัญหา ให้รัน `sigmaos-debug --no-sudo --print` โดยตรง มันจะพิมพ์ข้อมูลวินิจฉัยและเขียนไฟล์ `/tmp/sigmaos-debug.log` โดยไม่ถามหา sudo รวมถึงในกรณีติดตั้งจากแพ็กเกจซึ่ง `sigmaos debug` อาจล้มเหลวพร้อมข้อความ "Unknown SigmaOS command"

และคุณเจาะลึกแต่ละกลุ่มได้ด้วย:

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

ทุกคำสั่งรับ `--help` ได้ด้วยเช่นกัน ไม่ว่าคุณจะถามทั้งกลุ่ม (`sigmaos capture --help`) หรือคำสั่งเดียว (`sigmaos capture screenshot --help`)

### การเปิดเมนูจากเทอร์มินัล

เมนู SigmaOS ก็สั่งงานด้วยสคริปต์ได้เช่นกัน ซึ่งสะดวกสำหรับการตั้งปุ่มลัดของคุณเอง `sigmaos menu` จะเปิดเมนูที่จุดเริ่มต้น และคุณกระโดดตรงไปยังจุดใดก็ได้ในโครงสร้างเมนูด้วยการระบุชื่อ: `sigmaos menu summon appearance.theme` จะพาไปตัวเลือกธีมทันที `sigmaos menu toggle system` จะเปิดเมนูระบบ และปิดมันอีกครั้งถ้ามันเปิดอยู่แล้ว และ `sigmaos menu close` จะเก็บมันไป
