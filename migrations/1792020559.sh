echo "Theme the Fcitx candidate window with the current SigmaOS theme"

# Activation selects the theme; the refresh then renders it, since the current
# theme was staged before its template existed.
sigmaos-theme-set-fcitx5 --activate
sigmaos-theme-refresh
