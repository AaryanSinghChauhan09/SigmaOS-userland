echo "Let Chromium use the cameras of Snapdragon laptops through PipeWire"

if sigmaos-hw-aarch64-qualcomm; then
  source "$SIGMAOS_PATH/install/hardware/qualcomm/camera.sh"
  sigmaos-install-camera

  echo "Log out and back in to load the PipeWire camera backend."
fi
