# System: Environment, Toggles, Hardware, and Updates

Read this before setting environment variables or changing idle, power, language, network, audio, security, or update behavior.

## Environment Variables and Shell Setup

- Shell aliases, functions, and exports for terminals go in `~/.bashrc`. Updates never overwrite it.
- Variables the whole desktop should see go in a file in `~/.config/uwsm/env.d/` (e.g. `~/.config/uwsm/env.d/20-mine`, with `export NAME=value` lines). They take effect at the next login. These files run before the desktop starts, so a shell error in one sends the user back to the login screen: keep the syntax plain, and tell the user that moving the file out of `env.d` undoes it.
- SigmaOS's own session defaults (`TERMINAL=xdg-terminal-exec`, `EDITOR="sigmaos-launch-editor --inline"`, and so on) are in `$SIGMAOS_PATH/default/uwsm/default`; override them in `env.d` rather than editing `~/.config/uwsm/default`.

## Toggles

```bash
sigmaos toggle idle [stay-awake|allow-idle|status]   # Keep the machine awake (Super+Ctrl+I)
sigmaos toggle notification silencing                # Do not disturb
sigmaos toggle nightlight                            # Warm the screen now
sigmaos toggle screensaver                           # Screensaver on idle
sigmaos toggle suspend                               # Suspend in the system menu
sigmaos toggle crash-capture                         # "Process crashed" notifications
sigmaos crash mute <program> [on|off]                # ...for one program only
```

A scheduled night light needs hyprsunset running from login: set the profiles in `~/.config/hypr/hyprsunset.conf`, add `o.launch_on_start("hyprsunset")` to `~/.config/hypr/autostart.lua`, then `sigmaos restart hyprsunset` to start it now.

## Language, Region, and Time

```bash
sigmaos language [<code>|list]     # Display language of SigmaOS and its apps
sigmaos region formats [<code>|list|default]  # How dates, times, numbers, and units are written
sigmaos menu timezone              # Pick the timezone
sigmaos weather location --set <place>
```

## Power and Sleep

```bash
sigmaos powerprofiles list
sigmaos powerprofiles set [autodetect|ac|battery] [power-saver|balanced|performance]  # Remembered per power source
sigmaos hibernation setup          # Or: sigmaos hibernation remove
```

Idle and lock timing is in [`shell.md`](shell.md).

## Network, Bluetooth, and Audio

Network and Bluetooth panels are on Super+Ctrl+N and Super+Ctrl+B, and `nmtui` works for anything they don't cover.

```bash
sigmaos dns [Cloudflare|Google|DHCP|Custom]
sigmaos network band [auto|2.4|5|6]          # Pin the Wi-Fi band
sigmaos network password <interface>         # Print the Wi-Fi password
sigmaos network speedtest [down|up]
sigmaos bluetooth power <on|off|toggle>
sigmaos audio output switch                  # Next output, keeping mute
sigmaos audio input mute
sigmaos restart audio|bluetooth|wifi|trackpad   # When one gets stuck
```

## Security

```bash
sigmaos setup security fingerprint     # Fingerprint for sudo, polkit and the lock screen
sigmaos setup security fido2           # Security key for sudo and polkit
sigmaos setup security sshd            # SSH server, firewall, and an authorized key
sigmaos setup security ssh-agent
sigmaos remove security <fingerprint|fido2|sshd|sudoless-docker>
sigmaos sudo passwordless [MINUTES|permanent|--disable]
sigmaos drive password                 # Change the disk encryption password
```

These are interactive: run them in a terminal the user can see.

## Updates, Snapshots, and Recovery

Always update with `sigmaos update`, never `pacman -Syu` or `yay -Syu`: SigmaOS's update takes a snapshot first and runs its migrations and config updates with the new packages, and SigmaOS blocks a direct system upgrade.

```bash
sigmaos update                        # Snapshot, packages, migrations, config updates
sigmaos snapshot create               # Or: sigmaos snapshot restore
sigmaos channel set <stable|rc|edge>  # Which SigmaOS release stream to follow
sigmaos kernel [list|set <kernel>]    # Kernel Limine boots by default
sigmaos update firmware
sigmaos setup factory reset           # Back to a fresh install (destructive; confirm with the user first)
```

## AI Agents and Dictation

- `sigmaos default agent <name>` picks the coding agent that `sigmaos agent` and the bar's agents panel use. Personal rules for every agent go in `~/.agents/AGENTS.md` (`sigmaos agent instructions --edit`).
- `sigmaos agent account list|add|use` manages Claude, Codex and Grok subscription accounts; `sigmaos models use best <text|image|video|music>` runs the recommended open model of that kind on this machine.
- Dictation is Alt+Space, or hold Right Alt to talk; `sigmaos default dictation <superwhisper|voxtype|hex>` picks the backend. Superwhisper installs a `superwhisper` skill of its own for its settings.
