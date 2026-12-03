echo "Add launchers for the agent harnesses already installed"

# Installing a harness now adds a launcher of its own beside Agent, as signing
# in to a subscription does. Harnesses installed before that get theirs here,
# leaving any launcher already in place alone.
for entry in "$SIGMAOS_PATH"/default/applications/sigmaos-agent-*.desktop; do
  name=${entry##*/}
  agent=${name#sigmaos-agent-}
  agent=${agent%.desktop}
  [[ -f $HOME/.local/share/applications/$name ]] && continue
  if sigmaos-default-agent --installed "$agent" 2>/dev/null; then
    sigmaos-agent-launcher "$agent"
  fi
done

# Drawing the icon set links the launchers' new icons in right away, where they
# would otherwise wait for the next theme switch.
sigmaos-theme-set-icons || true
