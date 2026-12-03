echo "Build Snapdragon boot images with a stub that holds every device tree"

# linux-sigmaos-dtbs 7.3-42 ships more Snapdragon device trees than SigmaOS
# ARM's systemd stub has header room for, so ukify stops building the boot
# image. systemd-stub-sigmaos is the same stub with room for all of them, and
# sigmaos-update-qualcomm-device-trees names it in the UKI configuration once
# it is installed. The image is rebuilt, as the last kernel update's build may
# have failed. The marker records the rebuild as owed before the package is
# added, so a retry rebuilds even when the package is already there.
if ! sigmaos-hw-aarch64-qualcomm || ! grep -Fqx '# BEGIN SIGMAOS QUALCOMM DEVICE TREES' /etc/kernel/uki.conf 2>/dev/null; then
  exit 0
fi

rebuild_pending=/var/lib/sigmaos/migrations/1794844505-rebuild-pending
if [[ -e $rebuild_pending ]] || sigmaos-pkg-missing systemd-stub-sigmaos; then
  sudo install -Dm644 /dev/null "$rebuild_pending" || exit 1
  sigmaos-pkg-add systemd-stub-sigmaos || exit 1
fi

if [[ -e $rebuild_pending ]]; then
  rebuild_log=$(mktemp)
  trap 'rm -f "$rebuild_log"' EXIT
  sudo limine-mkinitcpio 2>&1 | tee "$rebuild_log"

  # limine-mkinitcpio reports a kernel it could not rebuild and still exits 0.
  if grep -q 'mkinitcpio failed for kernel' "$rebuild_log"; then
    echo "A boot image was not rebuilt. Fix the error above, then run sigmaos-migrate again before rebooting." >&2
    exit 1
  fi

  sudo rm -f "$rebuild_pending"
  sigmaos-state set reboot-required
fi
