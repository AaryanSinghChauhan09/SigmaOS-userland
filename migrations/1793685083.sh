echo "Switch NVIDIA machines on linux-sigmaos from DKMS to prebuilt NVIDIA modules"

# linux-sigmaos-nvidia-open ships the modules built with each kernel, so
# kernel updates no longer compile them. It only covers linux-sigmaos, so a
# machine with another kernel installed (1789325478 kept the previous one for
# recovery) stays on DKMS. One transaction with --ask 4 so pacman accepts
# replacing the conflicting nvidia-open-dkms in place.
if sigmaos-pkg-present nvidia-open-dkms linux-sigmaos &&
  [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) == "linux-sigmaos" ]]; then
  sudo pacman -S --noconfirm --ask 4 linux-sigmaos-nvidia-open
fi
