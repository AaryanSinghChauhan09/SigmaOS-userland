tmp=/tmp/sigmaos-generated
copy=$tmp
cat >"$tmp" <<EOF
command=$HOME/.local/share/sigmaos/bin/example
EOF
sudo install -m644 "$copy" /etc/sigmaos/example.conf
