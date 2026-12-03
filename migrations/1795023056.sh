echo "Install Fantasi, the image maker"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-pkg-add fantasi
fi
