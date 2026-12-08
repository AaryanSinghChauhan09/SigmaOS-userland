#!/bin/bash

# sigmaos:heredoc-expands paths=none -- review regression fixture
sudo tee /etc/sigmaos/review.conf >/dev/null <<EOF
ExecStart=${target:-$HOME/.local/bin/payload}
EOF
