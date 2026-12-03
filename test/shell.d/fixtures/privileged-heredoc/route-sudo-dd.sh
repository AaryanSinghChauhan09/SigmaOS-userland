sudo dd status=none of=/etc/sigmaos/boot.conf <<EOF
cmdline=$boot_params
EOF
