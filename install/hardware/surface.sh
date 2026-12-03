# The Marvell Wi-Fi firmware is for x86 Surfaces only; Snapdragon Surfaces use Qualcomm Wi-Fi.
if sigmaos-hw-surface && sigmaos-hw-x86; then
  sigmaos-pkg-add linux-firmware-marvell
fi
