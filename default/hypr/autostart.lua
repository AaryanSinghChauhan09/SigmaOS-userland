hl.on("hyprland.start", function()
  -- Slow app launch fix -- set systemd and D-Bus activation vars before
  -- starting session services.
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")

  hl.exec_cmd("sigmaos-launch-shell")
  hl.exec_cmd("sigmaos-provision-first-run")
  hl.exec_cmd("sigmaos-powerprofiles-init")
  hl.exec_cmd("sigmaos-hyprland-software-rendering")
  hl.exec_cmd(o.launch("sigmaos-hyprland-monitor-watch"))
  hl.exec_cmd(o.launch("udiskie --automount --no-notify --no-tray"))

  -- Start the herdr server inside the graphical session so its panes inherit
  -- WAYLAND_DISPLAY. Otherwise the first SSH login from a remote herdr starts
  -- it with a tty environment, and agents in its panes can't read the clipboard.
  -- setsid makes it lead its own session, as when herdr starts it itself, so
  -- remote clients don't ask to restart it on every attach.
  hl.exec_cmd(o.launch("setsid herdr server"))

  -- Run post-boot hooks after startup config has loaded.
  hl.exec_cmd("sleep 2 && sigmaos-hook post-boot")
end)
