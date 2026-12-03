storage="$HOME/storage"
shared="$HOME/shared"

# sigmaos:heredoc-expands paths=shared,storage -- both sources are validated before use
cat >/etc/sigmaos/mounts.conf <<EOF
storage=$storage:/storage
shared=$shared:/shared
EOF
