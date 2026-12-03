echo "Install Gliff on aarch64, now that SigmaOS's repositories build it there"

if sigmaos-hw-aarch64; then
  sigmaos-pkg-add gliff
fi
