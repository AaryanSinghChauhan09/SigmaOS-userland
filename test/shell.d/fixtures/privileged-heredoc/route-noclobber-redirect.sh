# `>|` is a plain redirect with noclobber overridden, not a redirect into a pipe.
cat >|/etc/sigmaos/agent.conf <<EOF
helper=$HOME/.local/share/sigmaos/bin/sigmaos-agent
EOF
