echo "Install cf (Cloudflare CLI) via mise wrapper"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-mise-install npm:cf cf
fi
