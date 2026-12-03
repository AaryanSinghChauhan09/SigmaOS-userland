# Setup user theme folder and seed the default only when no theme exists yet.
mkdir -p ~/.config/sigmaos/themes

# Each region names the theme a new user starts on (docs/regions.md).
default_theme=$(<"$SIGMAOS_PATH/default/regions/$(sigmaos-region)/theme")

if [[ ! -s $HOME/.local/state/sigmaos/current/theme.name ]]; then
  # iso-chroot and provision-owner both run without a live session to notify.
  if [[ ${SIGMAOS_SETUP_CONTEXT:-runtime} != "runtime" ]]; then
    SIGMAOS_THEME_HEADLESS=1 sigmaos-theme-set "$default_theme"
    rm -f ~/.config/google-chrome/SingletonLock ~/.config/chromium/SingletonLock # otherwise archiso owns the browser singleton
  else
    sigmaos-theme-set "$default_theme"
  fi
fi
sigmaos-theme-set-pi --activate
sigmaos-theme-set-fcitx5 --activate
# A headless theme set skips the retints, so the seeded config would keep its
# default icon theme until the first switch.
sigmaos-theme-set-qt

mkdir -p ~/.config/btop/themes
ln -snf "$HOME/.local/state/sigmaos/current/theme/btop.theme" ~/.config/btop/themes/current.theme
