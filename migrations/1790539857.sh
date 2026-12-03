echo "Install Monologue, the webcam recorder"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-pkg-add monologue
fi
