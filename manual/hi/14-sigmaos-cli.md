# SigmaOS CLI

SigmaOS को आमतौर पर हॉटकीज़ और SigmaOS मेनू (`Super + Space`) के ज़रिए नियंत्रित किया जाता है। लेकिन आप इसे `sigmaos` CLI के ज़रिए भी नियंत्रित कर सकते हैं। यह खास तौर पर तब मददगार होता है जब आप किसी AI एजेंट को अपने साथ कस्टमाइज़ेशन या कॉन्फ़िगरेशन पर काम करने दे रहे हों।

CLI के पास उन सभी आंतरिक टूल्स तक पहुँच है जिनका उपयोग मेनू के ज़रिए और अन्यथा दोनों तरह से किया जाता है। टर्मिनल में `sigmaos` चलाकर आप देख सकते हैं कि क्या-क्या उपलब्ध है।

यह कुछ इस तरह दिखता है:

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

डायग्नोस्टिक्स के लिए, सीधे `sigmaos-debug --no-sudo --print` चलाएँ। यह sudo के लिए पूछे बिना डायग्नोस्टिक्स प्रिंट करता है और `/tmp/sigmaos-debug.log` लिखता है, पैकेज इंस्टॉल पर भी, जहाँ `sigmaos debug` "Unknown SigmaOS command" के साथ विफल हो सकता है।

और आप हर समूह में और गहराई तक जा सकते हैं:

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

हर कमांड `--help` भी लेता है, चाहे आप किसी पूरे समूह से पूछें (`sigmaos capture --help`) या किसी एक कमांड से (`sigmaos capture screenshot --help`)।

### टर्मिनल से मेनू खोलना

SigmaOS मेनू को स्क्रिप्ट से भी चलाया जा सकता है, जो आपकी अपनी कीबाइंडिंग्स के लिए काम का है। `sigmaos menu` इसे रूट पर खोलता है, और आप इसका नाम बताकर ट्री में सीधे किसी भी बिंदु पर जा सकते हैं: `sigmaos menu summon appearance.theme` सीधे थीम पिकर पर जाता है, `sigmaos menu toggle system` सिस्टम मेनू खोलता है और अगर वह पहले से खुला हो तो उसे फिर से बंद कर देता है, और `sigmaos menu close` उसे हटा देता है।
