# Embed every Qualcomm device tree for systemd-stub to select from SMBIOS data,
# and the machine's own for it to fall back on.
# DeviceTreeAuto requires literal paths, so the list is written here and
# refreshed before every boot image build, when a kernel update can bring new
# or renamed trees.

if sigmaos-hw-aarch64-qualcomm; then
  sigmaos-pkg-add systemd-ukify

  (
    export SIGMAOS_QUALCOMM_DTB_ROOT SIGMAOS_QUALCOMM_DTB_DIR SIGMAOS_QUALCOMM_UKI_CONFIG SIGMAOS_IMAGE_BOOT_REBUILD SIGMAOS_PROC_ROOT
    sigmaos-update-qualcomm-device-trees --install
  )

  # limine runs pre.d's executables before it builds any boot image, the
  # kernel update's included. Root runs them, so the hook points at the
  # packaged command rather than a path under SIGMAOS_PATH a user may own.
  boot_hooks_dir=${SIGMAOS_QUALCOMM_BOOT_HOOKS_DIR:-/etc/boot/hooks/pre.d}
  mkdir -p "$boot_hooks_dir"
  ln -sfn /usr/bin/sigmaos-update-qualcomm-device-trees "$boot_hooks_dir/20-sigmaos-qualcomm-device-trees"
fi
