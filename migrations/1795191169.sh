echo "Install Flowtunes, endless music in the genre you pick"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-pkg-add flowtunes
fi
