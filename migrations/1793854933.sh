echo "Show the disk unlock prompt on Snapdragon X2 machines by loading their USB-C display drivers early"

# See install/hardware/qualcomm/glymur-display.sh.
rebuild_marker="${SIGMAOS_LIMINE_REBUILD_MARKER:-/var/lib/sigmaos/migrations/1793854933}"

if ! sigmaos-hw-aarch64-qualcomm || ! sigmaos-hw-match-device-tree qcom,glymur; then
  exit 0
fi

sudo env PATH="$PATH" SIGMAOS_PATH="$SIGMAOS_PATH" bash -euo pipefail -c '
  source "$SIGMAOS_PATH/install/hardware/qualcomm/glymur-display.sh"
'

# A marker records the machine-wide rebuild: another user's run must not repeat
# it, while a missing marker still retries an interrupted rebuild.
if [[ ! -e $rebuild_marker ]]; then
  rebuild_log=$(mktemp)
  trap 'rm -f "$rebuild_log"' EXIT
  sudo limine-mkinitcpio 2>&1 | tee "$rebuild_log"

  # limine-mkinitcpio reports a kernel it could not rebuild and still exits 0.
  # That image lacks the display drivers, so the migration stays pending.
  if grep -q 'mkinitcpio failed for kernel' "$rebuild_log"; then
    echo "A boot image was not rebuilt. Fix the error above, then run sigmaos-migrate again before rebooting." >&2
    exit 1
  fi

  sudo install -Dm644 /dev/null "$rebuild_marker"
fi

sigmaos-state set reboot-required
