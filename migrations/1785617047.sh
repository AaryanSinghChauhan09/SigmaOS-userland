echo "Install oh-my-pi (omp) via mise wrapper"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-mise-install github:can1357/oh-my-pi omp
fi
