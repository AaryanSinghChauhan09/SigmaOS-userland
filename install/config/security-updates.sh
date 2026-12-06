# Unattended security updates (Debian unattended-upgrades equivalent).
# Weekly timer -> sigmaos-security-update, which snapshots first (snapper on
# Btrfs, timeshift otherwise) then applies security-channel updates on apt
# systems or a full -Syu on Arch (no separate security repo upstream).
# Opt out: systemctl disable --now sigmaos-security-update.timer

if [[ ${SIGMAOS_SECURITY_UPDATES:-1} == "0" ]]; then
  echo "security updates disabled via SIGMAOS_SECURITY_UPDATES=0"
  exit 0
fi

install -Dm644 "$SIGMAOS_PATH/default/systemd/system/sigmaos-security-update.service" \
  /etc/systemd/system/sigmaos-security-update.service
install -Dm644 "$SIGMAOS_PATH/default/systemd/system/sigmaos-security-update.timer" \
  /etc/systemd/system/sigmaos-security-update.timer

systemctl daemon-reload
systemctl enable --now sigmaos-security-update.timer
