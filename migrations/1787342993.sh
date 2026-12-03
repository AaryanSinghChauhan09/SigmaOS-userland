echo "Install ori (OpenRouter's agent harness) via mise wrapper"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]]; then
  sigmaos-mise-install github:OpenRouterLabs/ori-releases ori
fi
