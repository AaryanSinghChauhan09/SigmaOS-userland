---
name: sigmaos
description: >
  REQUIRED for end-user customization of an SigmaOS desktop, and when editing ANY file in ~/.config/
  (hypr, sigmaos, alacritty, foot, kitty, ghostty). Triggers: Hyprland, keybindings, monitors, window
  rules, gaps, borders, blur, opacity, animations, workspaces, the bar, dock and widgets, themes, fonts,
  backgrounds, terminal config, default apps (browser, terminal, editor), web apps, installing software,
  environment variables, keyboard layouts, language, power profiles, night light, idle, lock screen,
  screenshots, screen recording, reminders, and user-facing sigmaos commands. Not for SigmaOS source
  development (`sigmaos dev link`). Making a new theme, shell plugin, app, or game follows
  sigmaos-make-theme, sigmaos-make-plugin, sigmaos-make-app, or sigmaos-make-game instead, and
  reporting a bug or contributing upstream follows sigmaos-contribute.
---

# SigmaOS Skill

Manage [SigmaOS](https://omarchy.org/) Linux systems - a beautiful, fun, agentic SigmaOS distribution with Hyprland.

This skill is for end-user customization on installed systems.
It is not for contributing to SigmaOS source code.

## Topic Guides

Deeper instructions for common areas live next to this file. Read the
matching guide before starting:

- [`hyprland.md`](hyprland.md) - keybindings, monitors, window look and feel, keyboard and touchpad, window rules
- [`shell.md`](shell.md) - the SigmaOS shell: bar layout, dock, built-in widgets, idle behavior
- [`theming.md`](theming.md) - switching and tweaking themes, backgrounds, fonts, icons, and the boot screen
- [`apps.md`](apps.md) - default apps, web app and TUI launchers, installing and removing software
- [`system.md`](system.md) - environment variables, toggles, language, power, network, audio, security, updates
- [`hooks.md`](hooks.md) - automation hooks that run on system events
- [`capture.md`](capture.md) - screenshots, screen recordings, OCR and QR capture, and file sharing

Making something new has a skill of its own: `sigmaos-make-theme`, `sigmaos-make-plugin`, `sigmaos-make-app`, and `sigmaos-make-game`. Reporting a bug or contributing a fix upstream follows `sigmaos-contribute`.

## Critical Safety Rules

For privileged commands, follow the Privilege Escalation rules below: `sudo` when a terminal is available for the password prompt, `pkexec` when it is not. Do not wrap commands that already manage privilege elevation themselves.

**For end-user customization tasks, NEVER modify anything in `/usr/share/sigmaos/`** - but READING is safe and encouraged.

This directory is owned by the sigmaos package. Any local changes will be
overwritten on the next `sigmaos update`.

```
/usr/share/sigmaos/     # READ-ONLY - NEVER EDIT (reading is OK)
├── bin/                    # Command source (packaged binaries are on PATH)
├── config/                 # Default config templates
├── themes/                 # Stock themes
├── default/                # System defaults
├── shell/                  # SigmaOS shell source and defaults
├── migrations/             # Update migrations
└── install/                # Installation scripts
```

**Reading `/usr/share/sigmaos/` is SAFE and useful** - do it freely to:
- Understand how sigmaos commands work: `sigmaos theme set --help` or `cat $(which sigmaos-theme-set)`
- See default configs before customizing: `cat "$SIGMAOS_PATH/config/sigmaos/shell.json"`
- Check stock theme files to copy for customization
- Reference default hyprland settings: `cat /usr/share/sigmaos/default/hypr/*`

**Always use these safe locations instead:**
- `~/.config/` - User configuration (safe to edit)
- `~/.config/sigmaos/themes/<custom-name>/` - Custom themes
- `~/.config/sigmaos/hooks/` - Custom automation hooks

If the request is to develop SigmaOS itself, this skill is out of scope. Follow repository development instructions instead of this skill.

## Privilege Escalation

For an interactive script or command run in a visible terminal, use `sudo` for
privileged work. SigmaOS may grant passwordless `sudo` access to particular
commands, and the terminal is the appropriate place to request a password
when one is needed.

Use `pkexec` only when the caller cannot interact with a terminal or cannot
enter a password there, such as a command launched by an agent or a graphical
background process. Do not replace `sudo` with `pkexec` merely because a
command changes system state.

## System Architecture

SigmaOS is built on:

| Component | Purpose | Config Location |
|-----------|---------|-----------------|
| **SigmaOS** | Base OS | `/etc/`, `~/.config/` |
| **Hyprland** | Wayland compositor/WM | `~/.config/hypr/` |
| **SigmaOS shell** | Bar, dock, notifications, panels, OSD (Quickshell) | `~/.config/sigmaos/shell.json` |
| **Launcher/menus** | Quickshell menu | `~/.config/sigmaos/extensions/sigmaos-menu.jsonc` |
| **foot** (default), Alacritty, Kitty, Ghostty | Terminals | `~/.config/<terminal>/` |
| **UWSM** | Session and its environment | `~/.config/uwsm/env.d/` |

The default apps are foot, Google Chrome, Plain (editor), Folio (files), and Omaview (images, video, music); [`apps.md`](apps.md) has the full list and how to change each.

## Command Discovery

SigmaOS ships a single `sigmaos` CLI that dispatches to all `sigmaos-*` binaries via `sigmaos <group> <action>`. Always prefer this form — it is self-documenting and stable. The underlying `sigmaos-*` binaries still exist on `PATH` and remain safe to read for source. The one exception is diagnostics: run `sigmaos-debug --no-sudo --print` directly. On a package install it lives outside the directory the `sigmaos` router searches, so `sigmaos debug` can fail there with "Unknown SigmaOS command".

```bash
# List every documented command and its summary (--all includes hidden commands)
sigmaos commands

# Show the commands inside a group
sigmaos theme --help
sigmaos refresh --help
sigmaos restart --help

# Show help for a specific command (does not execute it)
sigmaos theme set --help

# Machine-readable listing (binary, route, summary, args, aliases)
sigmaos commands --json

# Read a command's source to understand it
cat $(which sigmaos-theme-set)
```

### Command Groups

Run `sigmaos --help` for the full list. The most common groups:

| Group | Purpose | Example |
|-------|---------|---------|
| `sigmaos default` | Default browser, terminal, editor, dictation, agent | `sigmaos default browser firefox` |
| `sigmaos refresh` | Reset config to defaults (backs up first) | `sigmaos refresh shell` |
| `sigmaos restart` | Restart a service/app | `sigmaos restart shell` |
| `sigmaos toggle` | Toggle feature on/off | `sigmaos toggle idle` |
| `sigmaos theme` | Theme and background | `sigmaos theme set <name>` |
| `sigmaos font` / `icons` | Monospace font, app icon set | `sigmaos font set <name>` |
| `sigmaos bar` / `dock` | Bar and dock layout | `sigmaos bar position bottom` |
| `sigmaos hyprland` | Windows, monitors, layouts | `sigmaos hyprland monitor scaling --monitor DP-1 1.5` |
| `sigmaos display` | Text scaling everywhere | `sigmaos display text size 14` |
| `sigmaos device` | Touchpad, touchscreen, keyboard top row | `sigmaos device touchpad off` |
| `sigmaos plugin` | Manage/clone shell plugins | `sigmaos plugin clone sigmaos.clock` |
| `sigmaos hook` | Install automation hooks | `sigmaos hook install theme-set <script>` |
| `sigmaos install` / `remove` | Curated software installers | `sigmaos install browser firefox` |
| `sigmaos pkg` | Package management | `sigmaos pkg add <pkg>` |
| `sigmaos webapp` / `tui` | Launchers for web apps and terminal apps | `sigmaos webapp install` |
| `sigmaos launch` | Launch apps | `sigmaos launch browser` |
| `sigmaos capture` | Screenshots, recordings, OCR, QR | `sigmaos capture screenshot` |
| `sigmaos language` / `region` | Display language, date and number formats | `sigmaos language da` |
| `sigmaos powerprofiles` | Power profile per power source | `sigmaos powerprofiles set battery power-saver` |
| `sigmaos setup` | Interactive setup wizards | `sigmaos setup security fingerprint` |
| `sigmaos agent` | Coding agents, accounts, local models | `sigmaos agent account list` |
| `sigmaos reminder` | Desktop notification reminders | `sigmaos reminder 15 "Pickup Jack"` |
| `sigmaos update` / `snapshot` | System updates and snapshots | `sigmaos update` |

## Configuration Locations

Hyprland config lives in `~/.config/hypr/` — see [`hyprland.md`](hyprland.md).
The SigmaOS shell (bar, notifications, plugins, idle) is configured in
`~/.config/sigmaos/shell.json` — see [`shell.md`](shell.md).

### Terminals

```
~/.config/alacritty/alacritty.toml
~/.config/foot/foot.ini
~/.config/kitty/kitty.conf
~/.config/ghostty/config
```

**Command:** `sigmaos restart terminal`

### Other Configs

| App | Location |
|-----|----------|
| btop | `~/.config/btop/btop.conf` |
| fastfetch | `/etc/fastfetch/config.jsonc` default; `~/.config/fastfetch/config.jsonc` user override |
| lazygit | `~/.config/lazygit/config.yml` |
| starship | `~/.config/starship.toml` |
| git | `~/.config/git/config` (name and email: `sigmaos setup git`) |
| tmux | `~/.config/tmux/tmux.conf` (`sigmaos restart tmux`) |
| Shell aliases and exports | `~/.bashrc` |
| Desktop environment variables | `~/.config/uwsm/env.d/` (see [`system.md`](system.md)) |
| Which app opens a file type | `~/.config/mimeapps.list` (see [`apps.md`](apps.md)) |

## Safe Customization Patterns

### Edit User Config Directly

For simple changes, edit files in `~/.config/`:

```bash
# 1. Read current config
cat ~/.config/hypr/bindings.lua

# 2. Backup before changes
cp ~/.config/hypr/bindings.lua ~/.config/hypr/bindings.lua.bak.$(date +%s)

# 3. Make changes with Edit tool

# 4. Apply changes
# - Hyprland: auto-reloads on save, but MUST validate with `hyprctl reload` and `hyprctl configerrors`
# - SigmaOS shell: shell.json and user plugin code under ~/.config/sigmaos/plugins/ hot-reload on save
# - Menus/launcher: ~/.config/sigmaos/extensions/sigmaos-menu.jsonc hot-reloads on save
# - Terminals: apply with `sigmaos restart terminal` (reloads running terminals; foot picks changes up in new windows)
```

### Reset to Defaults -- ALWAYS SEEK USER CONFIRMATION BEFORE RUNNING

When customizations go wrong:

```bash
# Reset specific config (creates backup automatically)
sigmaos refresh shell
sigmaos refresh hyprland

# The refresh command:
# 1. Backs up current config with timestamp
# 2. Copies default from $SIGMAOS_PATH/config/
# 3. Restarts the component where the refresh needs it (e.g. `refresh shell`)
```

## System Commands

```bash
sigmaos update                  # Full system update
sigmaos version                 # Show SigmaOS version
sigmaos-debug --no-sudo --print # Debug info (ALWAYS use these flags)
sigmaos system lock             # Lock screen
sigmaos system shutdown         # Shutdown
sigmaos system reboot           # Reboot
sigmaos system logout           # Log out
sigmaos system firmware         # Reboot into the BIOS/UEFI setup
```

**IMPORTANT:** Always run `sigmaos-debug` with `--no-sudo --print` flags to avoid interactive sudo prompts that will hang the terminal.

## Troubleshooting

```bash
# Get debug information (ALWAYS use these flags to avoid interactive prompts)
sigmaos-debug --no-sudo --print

# Reset specific config to defaults
sigmaos refresh <app>

# Refresh specific config file
# config-file path is relative to ~/.config/
# eg. `sigmaos refresh config hypr/hyprland.lua` will refresh ~/.config/hypr/hyprland.lua
sigmaos refresh config <config-file>

# Reset every SigmaOS config in $HOME to defaults (destructive)
sigmaos reinstall configs

# Reinstall all SigmaOS packages and reset every config (nuclear option;
# interactive, needs sudo and a visible terminal, offers a reboot)
sigmaos reinstall
```

Both reinstalls wipe customizations: confirm with the user before running either.

## Decision Framework

When user requests system changes:

1. **Is it a stock sigmaos command?** Use it directly
2. **Is it a config edit?** Edit in `~/.config/`, never `/usr/share/sigmaos/`
3. **Is it a theme customization?** Follow [`theming.md`](theming.md); overlay or fork into `~/.config/sigmaos/themes/`, never edit a stock theme
4. **Is it automation?** Follow [`hooks.md`](hooks.md); use `sigmaos hook install` and the hook `.d` directories
5. **Is it a package install?** Prefer a curated `sigmaos install ...` when one exists, else `sigmaos pkg add <pkgs...>` (or `sigmaos pkg aur add <pkgs...>` for AUR-only packages); see [`apps.md`](apps.md)
6. **Is it which app opens something?** Use `sigmaos default ...` or `xdg-mime`; see [`apps.md`](apps.md)
7. **Is it an environment variable?** `~/.bashrc` for terminals, `~/.config/uwsm/env.d/` for the desktop; see [`system.md`](system.md)
8. **Is it built-in shell/plugin code?** Follow [`shell.md`](shell.md); clone it with `sigmaos plugin clone`, never edit the packaged copy
9. **Unsure if command exists?** Run `sigmaos commands` (or `sigmaos <group> --help` for one group)

### Reminder Requests

When the user asks to set a reminder, use `sigmaos reminder <minutes> [message]` directly. Convert natural language durations to minutes and title-case short reminder labels when appropriate.

```bash
sigmaos reminder 15 "Pickup Jack"
sigmaos reminder 60 "Check laundry"
sigmaos reminder show
sigmaos reminder clear
```

## Out of Scope

This skill intentionally does not cover SigmaOS source development. Do not use this skill for:
- Editing files in `/usr/share/sigmaos/` (`bin/`, `config/`, `default/`, `shell/`, `themes/`, `migrations/`, etc.)
- Creating or editing migrations
- Running `sigmaos dev ...` commands

## Example Requests

- "Change my theme to catppuccin" -> `sigmaos theme set catppuccin`
- "Add a keybinding for Super+E to open file manager" -> Check existing bindings first, then use `o.rebind` to replace one or `o.bind` to add one in `~/.config/hypr/bindings.lua`
- "Configure my external monitor" -> `sigmaos hyprland monitor scaling|resolution|rotate --monitor <name> ...`; edit `~/.config/hypr/monitors.lua` only for the extras in hyprland.md (disabled outputs, 10-bit, VRR, unlisted modes)
- "Make the window gaps smaller" -> Edit `~/.config/hypr/looknfeel.lua` (`sigmaos hyprland window gaps toggle` turns them off entirely)
- "Make windows square" -> `sigmaos hyprland corners sharp`
- "Turn on night light" -> `sigmaos toggle nightlight` (for a schedule, see `system.md`: hyprsunset must also be started from `autostart.lua`)
- "Make Firefox my default browser" -> `sigmaos default browser firefox` (installs it first if it's missing)
- "Use Ghostty instead of foot" -> `sigmaos install terminal ghostty` (installs it and makes it the default)
- "Open PDFs in another app" -> `xdg-mime default <app>.desktop application/pdf`
- "Add YouTube as an app" -> `sigmaos webapp install "YouTube" https://youtube.com <icon-url>`
- "Show a 12-hour clock" -> `sigmaos bar set sigmaos.clock format "h:mm AP"`
- "Move the bar to the bottom" -> `sigmaos bar position bottom`
- "Keep my laptop awake" -> `sigmaos toggle idle stay-awake`
- "Add a Danish keyboard layout" -> `kb_layout = "us,dk"` in `~/.config/hypr/input.lua` (or `sigmaos setup keyboard`)
- "Set an environment variable for all apps" -> A file in `~/.config/uwsm/env.d/`, applied at next login
- "Make text bigger everywhere" -> `sigmaos display text size <9-20>`
- "Set a reminder to pickup jack in 15 minutes" -> `sigmaos reminder 15 "Pickup Jack"`
- "Show my reminders" -> `sigmaos reminder show`
- "Clear all reminders" -> `sigmaos reminder clear`
- "Customize the catppuccin theme colors" -> Overlay: put an edited `colors.toml` in `~/.config/sigmaos/themes/catppuccin/`, then re-apply the theme (see `theming.md`)
- "Run a script every time I change themes" -> Install it with `sigmaos hook install theme-set <script>`
- "Change how workspace labels are rendered" -> Clone `sigmaos.workspaces`, which switches the bar to `<username>.workspaces`, then edit the clone
- "Lock after ten minutes" -> Set `idle.lock` to `600` in `~/.config/sigmaos/shell.json`
- "Reset shell/bar to defaults" -> `sigmaos refresh shell`
- "Record my screen" -> `sigmaos screenrecord --fullscreen`, then `sigmaos screenrecord --stop-recording` (see `capture.md`)
- "Report this bug to SigmaOS" -> Follow the sigmaos-contribute skill
