mask=$((1 << bits))

cat >/etc/sigmaos/agent.conf <<EOF
helper=$HOME/.local/share/sigmaos/bin/sigmaos-agent
EOF
