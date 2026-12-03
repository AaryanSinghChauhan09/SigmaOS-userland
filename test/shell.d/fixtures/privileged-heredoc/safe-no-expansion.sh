cat <<EOF | sudo tee /etc/udev/rules.d/99-sigmaos.rules >/dev/null
SUBSYSTEM=="power_supply", ATTR{type}=="Mains", RUN+="/usr/bin/sigmaos-powerprofiles-set"
EOF
