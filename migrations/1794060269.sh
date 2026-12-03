echo "Quiet the efivarfs mount error Snapdragon laptops print at boot"

# See install/hardware/qualcomm/initramfs.sh. The boot image picks the hook up
# the next time it is rebuilt, which every kernel update does; the message is
# harmless until then, so this does not rebuild it now.
if ! sigmaos-hw-aarch64-qualcomm; then
  exit 0
fi

# Another user's run already wrote it.
if [[ -f /etc/initcpio/install/sigmaos-quiet-efivars ]] &&
  grep -Fqx "HOOKS+=(sigmaos-quiet-efivars)" /etc/mkinitcpio.conf.d/qualcomm-platform.conf 2>/dev/null; then
  exit 0
fi

sudo env PATH="$PATH" SIGMAOS_PATH="$SIGMAOS_PATH" bash -euo pipefail -c '
  source "$SIGMAOS_PATH/install/hardware/qualcomm/initramfs.sh"
'
