# SigmaOS CLI

SigmaOS සාමාන්‍යයෙන් පාලනය කරන්නේ කෙටිමං යතුරු සහ SigmaOS menu එක (`Super + Space`) හරහාය. නමුත් ඔබට එය `sigmaos` CLI එක හරහාද පාලනය කළ හැකිය. ඔබ සමඟ එක්ව අභිරුචිකරණය හෝ වින්‍යාස කිරීම සිදු කිරීමට AI agent කෙනෙකු ලවා වැඩ කරවන විට මෙය විශේෂයෙන් උපකාරී වේ.

menu එක හරහා සහ වෙනත් ආකාරවලින් භාවිතා කරන සියලුම අභ්‍යන්තර මෙවලම් වෙත CLI එකට ප්‍රවේශය ඇත. terminal එකේ `sigmaos` ධාවනය කිරීමෙන් ලබා ගත හැකි සියල්ල ඔබට දැක ගත හැකිය.

එය මේ වගේ දෙයක් ලෙස පෙනේ:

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

රෝග විනිශ්චය සඳහා, `sigmaos-debug --no-sudo --print` කෙලින්ම ධාවනය කරන්න. එය රෝග විනිශ්චය තොරතුරු මුද්‍රණය කරන අතර sudo සඳහා විමසීමකින් තොරව `/tmp/sigmaos-debug.log` වෙත ලියයි, `sigmaos debug` එක "Unknown SigmaOS command" යනුවෙන් අසාර්ථක විය හැකි package ස්ථාපනයන්හිදී පවා එය එසේ කරයි.

තවද ඔබට සෑම group එකක් ගැනම වඩාත් ගැඹුරින් සොයා බැලිය හැකිය:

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

සෑම command එකක්ම `--help` ද පිළිගනියි, ඔබ සම්පූර්ණ group එකක් ගැන (`sigmaos capture --help`) හෝ තනි command එකක් ගැන (`sigmaos capture screenshot --help`) ඇසුවත් එය එසේමය.

### terminal එකෙන් menu එක විවෘත කිරීම

SigmaOS menu එක script කළ හැකි අතර, එය ඔබේම keybindings සඳහා පහසු වේ. `sigmaos menu` එක එය root එකේ විවෘත කරයි, තවද එය නම් කිරීමෙන් ඔබට ගසේ ඕනෑම ස්ථානයකට කෙලින්ම යා හැකිය: `sigmaos menu summon appearance.theme` එක කෙලින්ම theme picker එක වෙත යයි, `sigmaos menu toggle system` එක system menu එක විවෘත කරන අතර එය දැනටමත් විවෘතව තිබේ නම් එය නැවත වසා දමයි, තවද `sigmaos menu close` එක එය ඉවත් කරයි.
