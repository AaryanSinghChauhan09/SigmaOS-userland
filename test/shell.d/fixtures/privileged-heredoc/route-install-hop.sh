tmp=$(mktemp)

cat >"$tmp" <<EOF
#!/bin/bash
exec "$HOME/.local/share/sigmaos/bin/sigmaos-agent" "$@"
EOF

sudo install -m 0755 "$tmp" /usr/local/bin/sigmaos-agent-shim
