tmp=/tmp/sigmaos-generated
cat >"$tmp" <<EOF
command=$HOME/.local/share/sigmaos/bin/example
EOF
sudo install -m644 "${tmp}" /etc/sigmaos/example.conf
