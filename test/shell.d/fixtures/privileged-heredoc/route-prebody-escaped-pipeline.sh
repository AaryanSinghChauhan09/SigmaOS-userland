#!/bin/bash

cat <<EOF | \
  sudo tee /etc/sigmaos/review.conf
ExecStart=$HOME/.local/bin/payload
EOF
