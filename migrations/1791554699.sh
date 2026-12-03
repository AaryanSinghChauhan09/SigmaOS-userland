echo "Switch to SigmaOS's power-profiles-daemon build with CPPC support for ARM laptops"

# Stock power-profiles-daemon has no driver for cppc_cpufreq, so ARM laptops
# only get placeholder profiles that change nothing. pacman -Q also answers for
# the provided name, so check for the SigmaOS build itself.
if sigmaos-pkg-present power-profiles-daemon && sigmaos-pkg-missing sigmaos-power-profiles-daemon; then
  # One transaction with --ask 4 so pacman accepts replacing the conflicting
  # power-profiles-daemon in place; dependents stay satisfied through the
  # provides.
  sudo pacman -S --noconfirm --ask 4 sigmaos-power-profiles-daemon

  # The running daemon keeps the old binary until restarted, and only the new
  # one offers a performance profile, so reapply the AC/battery choice after.
  # Leave a daemon the user stopped or masked alone: setting a profile would
  # start it through D-Bus activation, or fail when it is masked.
  if systemctl is-active --quiet power-profiles-daemon.service; then
    sudo systemctl try-restart power-profiles-daemon.service
    # Switching needs polkit's active-session grant, which an update over SSH
    # lacks; sigmaos-powerprofiles-init applies it at the next login instead.
    sigmaos-powerprofiles-set autodetect || echo "The power profile will be applied at the next login"
  fi
fi
