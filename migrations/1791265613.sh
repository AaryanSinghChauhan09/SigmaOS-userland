echo "Install the Dell XPS 13 Panther Lake speaker firmware"

if sigmaos-hw-dell-xps13-dx13260-ptl; then
  source "$SIGMAOS_PATH/install/hardware/dell-xps13-ptl-speaker-firmware.sh"
  sigmaos-state set reboot-required
fi
