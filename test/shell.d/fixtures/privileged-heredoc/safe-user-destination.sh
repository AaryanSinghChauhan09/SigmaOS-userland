mkdir -p ~/.config/sigmaos

cat >~/.config/sigmaos/agent.conf <<EOF
helper=$HOME/.local/share/sigmaos/bin/sigmaos-agent
EOF

cat >"$HOME/.local/bin/sigmaos-shim" <<EOF
exec "$SIGMAOS_PATH/bin/sigmaos-agent" "$@"
EOF
