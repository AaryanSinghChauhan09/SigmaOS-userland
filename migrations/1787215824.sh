echo "Install hey (hey-cli) via mise wrapper"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-mise-install github:basecamp/hey-cli hey
fi
