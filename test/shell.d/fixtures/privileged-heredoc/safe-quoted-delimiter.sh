cat <<'EOF' | sudo tee /etc/udev/rules.d/99-sigmaos.rules >/dev/null
SUBSYSTEM=="power_supply", RUN+="/usr/bin/sigmaos-powerprofiles-set $HOME"
EOF

cat <<"XML" | sudo tee /etc/sigmaos/agent.xml >/dev/null
<config path="$HOME/.local/share/sigmaos" />
XML
