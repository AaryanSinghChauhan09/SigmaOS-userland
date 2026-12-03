# The catalog entry holds a real newline, not a literal \n: the card renders the
# body as it arrives, and elides past three lines.
sigmaos-notification-send -u critical -g  "$(sigmaos-i18n firstRun.keybindingsTitle)" \
  "$(sigmaos-i18n firstRun.keybindingsBody)" \
  --exec sigmaos-menu-keybindings
