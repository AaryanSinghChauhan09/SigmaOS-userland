# Set default XCompose that is triggered with Shift + CapsLock
tee ~/.XCompose >/dev/null <<EOF
# Run sigmaos-restart-xcompose to apply changes

# Include fast emoji access
include "/usr/share/sigmaos/default/xcompose"

# Identification
<Multi_key> <space> <n> : "$SIGMAOS_USER_NAME"
<Multi_key> <space> <e> : "$SIGMAOS_USER_EMAIL"
EOF
