echo "Install Gliff, the Hyprland remote desktop over SSH"

# Gliff has no aarch64 build (install/sigmaos-x86_64-only.packages).
if sigmaos-hw-x86; then
  sigmaos-pkg-add gliff
fi
