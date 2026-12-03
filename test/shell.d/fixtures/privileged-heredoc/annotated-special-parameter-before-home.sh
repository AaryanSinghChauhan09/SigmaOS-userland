# sigmaos:heredoc-expands paths=none -- the positional argument is a scalar
sudo tee /etc/sigmaos/example.conf <<EOF
argument=$1
command=$HOME/.local/share/sigmaos/bin/example
EOF
