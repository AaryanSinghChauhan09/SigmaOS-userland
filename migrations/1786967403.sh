echo "Install Kimi coding agent mise wrapper"

if [[ ! -f $HOME/.local/state/sigmaos/preinstalls-removed ]] && sigmaos-cmd-missing kimi; then
  sigmaos-mise-install npm:@moonshot-ai/kimi-code kimi
fi
