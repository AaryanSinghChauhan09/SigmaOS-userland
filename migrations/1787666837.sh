echo "Enable Dell XPS 13 sidecar speaker amplifiers"

if sigmaos-hw-dell-xps13-sidecar-amps; then
  source "$SIGMAOS_PATH/install/hardware/dell-xps13-sidecar-amps.sh"
  sigmaos-state set reboot-required
fi
