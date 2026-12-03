echo "Install Hype, the Markdown presentation app"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-pkg-add hype
fi
