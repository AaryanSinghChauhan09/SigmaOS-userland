DROP_IN=/etc/systemd/system/sigmaos-agent.service.d/override.conf

cat <<EOF | sudo tee "$DROP_IN" >/dev/null
[Service]
ExecStart=$SIGMAOS_PATH/bin/sigmaos-agent
EOF
