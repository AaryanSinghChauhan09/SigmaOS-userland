notify_wifi() {
  sigmaos-notification-send -u critical -g 󰖩 "$(sigmaos-i18n firstRun.wifiTitle)" "$(sigmaos-i18n firstRun.wifiBody)" \
    --exec sigmaos-shell shell toggle sigmaos.network
}

announce_network() {
  # Ethernet is still negotiating DHCP when the session starts, so probing
  # right away calls a working machine offline. NetworkManager reports startup
  # complete once it has tried every connection it could auto-activate, which
  # is the first moment the answer means anything.
  nm-online -q -s -t 30

  # -x takes that answer as it stands rather than waiting out the timeout, so
  # a laptop with nothing to connect to gets prompted immediately.
  if ! nm-online -q -x -t 30; then
    notify_wifi
    # Nothing to install until a link lands, so hold those prompts
    # for however long that takes. nm-online has no "forever", so wait out its
    # timeout as often as needed.
    until nm-online -q -t 86400; do :; done
  fi

  # Both setups install packages, so they wait for the link. Each invites only
  # once, and only when there is something to set up.
  bash "$SIGMAOS_PATH/install/user/first-run/setup-agent.hook"
  bash "$SIGMAOS_PATH/install/user/first-run/setup-fingerprint.hook"
}

# Detached, so a slow or absent connection never holds up the rest of first run.
announce_network &
