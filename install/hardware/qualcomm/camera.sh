# Snapdragon cameras run through libcamera, which apps reach through
# PipeWire's libcamera backend.

if sigmaos-hw-aarch64-qualcomm; then
  sigmaos-pkg-add pipewire-libcamera
fi
