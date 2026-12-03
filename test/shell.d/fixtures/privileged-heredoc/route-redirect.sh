# A plain redirect into /etc, no sudo: the command re-execs itself as root.
cat >/etc/sigmaos/agent.conf <<EOF
helper=$HOME/.local/share/sigmaos/bin/sigmaos-agent
EOF
