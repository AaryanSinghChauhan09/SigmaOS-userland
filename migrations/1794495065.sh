echo "Add Terminal and Browser to the app launcher"

# Only these two, so apps the user removed from the launcher stay removed.
mkdir -p ~/.local/share/applications
cp "$SIGMAOS_PATH/applications/sigmaos-terminal.desktop" "$SIGMAOS_PATH/applications/sigmaos-browser.desktop" ~/.local/share/applications/
update-desktop-database ~/.local/share/applications
sigmaos-theme-set-icons || true
