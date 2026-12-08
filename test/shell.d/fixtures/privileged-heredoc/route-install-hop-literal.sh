#!/bin/bash

cat <<EOF >/tmp/sigmaos-review-unit
[Service]
ExecStart=$HOME/.local/bin/payload
EOF
sudo install -m 644 /tmp/sigmaos-review-unit /etc/systemd/system/review.service
