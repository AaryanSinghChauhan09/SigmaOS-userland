# Changelog

## Unreleased

### Added

- Add sigmaos-sources (software sources manager) + menu entry (2026-12-06, `57d003e`)
- Add sigmaos-settings (Manjaro-style settings GUI hub) (2026-12-06, `3e90a60`)
- Add sigmaos-updater (Manjaro-style update manager TUI) (2026-12-06, `b00004e`)
- Add sigmaos-software (Manjaro-style package manager TUI) (2026-12-06, `7c0f098`)
- Add sigmaos-kernel-manager (Manjaro-style kernel GUI) (2026-12-06, `372fc82`)
- Add unattended security updates (sigmaos-security-update + timer) (2026-12-06, `af1fbfe`)

### Fixed

- repair desktop entries and i18n pipeline left pointing at omarchy names (2026-12-06, `3029099`)
- fix live-config and script references left by the omarchy rename (2026-12-06, `31b3108`)
- Fix command metadata headers on new sigmaos-* tools (2026-12-06, `6dac73d`)
- bridge OMARCHY_/SIGMAOS_ install env contract in apply-system (2026-12-06, `091dd8a`)

### Changed

- add the pacman platform guard the settings PKGBUILDs already ship-conditionally (2026-12-07, `fe17381`)
- bt-agent.service: skip when the bt-agent binary is absent (2026-12-07, `f9aeebc`)
- restore exec bit on sigmaos-remove-service-{dropbox,tailscale} (2026-12-07, `bd55cf8`)
- Rename OMARCHY runtime contract to SIGMAOS across userland (2026-12-06, `6eec821`)
- Ship reflector in sigmaos-base for mirror speed-tests (2026-12-06, `d05469c`)
- surface sigmaos-software, sigmaos-settings, sigmaos-kernel-manager (2026-12-06, `0e4f5ed`)
- sigmaos-updater: add --status for tray widgets, fix no-arg default (2026-12-06, `49db885`)
- SigmaOS fork of Omarchy: rebrand identity, add fork policy (2026-11-23, `846060e`)
