echo "Give Snapdragon power profiles a CPU frequency floor for bursty work"

# See bin/sigmaos-powerprofiles-floor. Another user's run has already enabled
# the service, so it is only started.
if ! sigmaos-hw-aarch64-qualcomm; then
  exit 0
fi

if [[ ! -e /etc/systemd/system/sigmaos-powerprofiles-floor.service ]]; then
  sudo env PATH="$PATH" SIGMAOS_PATH="$SIGMAOS_PATH" bash -euo pipefail -c '
    source "$SIGMAOS_PATH/install/hardware/qualcomm/powerprofiles-floor.sh"
  '
fi

sudo systemctl start sigmaos-powerprofiles-floor.service
