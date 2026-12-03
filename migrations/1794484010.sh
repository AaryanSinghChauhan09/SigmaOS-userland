echo "Draw SigmaOS's own app icons in the current theme's colors"

# The refresh draws the icons in the current theme's colors and links them over
# the packaged ones. A theme the user removed can't be refreshed; its icons come
# with the next theme they pick.
theme=$(cat "$HOME/.local/state/sigmaos/current/theme.name" 2>/dev/null || true)
if [[ -n $theme && ( -d $SIGMAOS_PATH/themes/$theme || -d $HOME/.config/sigmaos/themes/$theme ) ]]; then
  sigmaos-theme-refresh
fi
