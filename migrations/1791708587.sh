echo "Install Signed, the PDF signing app"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-pkg-add signed
fi
