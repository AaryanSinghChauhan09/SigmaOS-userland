echo "Install basecamp (basecamp-cli) via mise wrapper"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-mise-install github:basecamp/basecamp-cli basecamp
fi
