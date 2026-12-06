# SigmaOS CLI

SigmaOS는 보통 단축키와 SigmaOS 메뉴(`Super + Space`)를 통해 제어합니다. 하지만 `sigmaos` CLI를 통해서도 제어할 수 있습니다. AI agent와 함께 맞춤 설정이나 구성을 작업할 때 특히 유용합니다.

이 CLI는 메뉴와 그 외 경로 모두에서 사용되는 모든 내부 도구에 접근할 수 있습니다. 터미널에서 `sigmaos`를 실행하면 사용 가능한 모든 항목을 볼 수 있습니다.

모습은 대략 이렇습니다:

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

진단이 필요하면 `sigmaos-debug --no-sudo --print`를 직접 실행하세요. sudo를 묻지 않고 진단 정보를 출력하고 `/tmp/sigmaos-debug.log`에 기록합니다. 패키지 설치 중 `sigmaos debug`가 "Unknown SigmaOS command" 오류로 실패할 수 있는 경우에도 마찬가지입니다.

그리고 모든 그룹을 더 깊이 파고들 수도 있습니다:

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

모든 명령은 `--help`도 지원합니다. 그룹 전체에 대해 물어보든(`sigmaos capture --help`) 단일 명령에 대해 물어보든(`sigmaos capture screenshot --help`) 마찬가지입니다.

### 터미널에서 메뉴 열기

SigmaOS 메뉴도 스크립트로 제어할 수 있어 직접 만든 단축키에 쓰기 좋습니다. `sigmaos menu`는 루트에서 메뉴를 열고, 이름을 지정하면 트리의 원하는 지점으로 곧바로 이동할 수 있습니다. `sigmaos menu summon appearance.theme`는 테마 선택기로 바로 이동하고, `sigmaos menu toggle system`은 시스템 메뉴를 열며 이미 열려 있으면 다시 닫고, `sigmaos menu close`는 메뉴를 치웁니다.
