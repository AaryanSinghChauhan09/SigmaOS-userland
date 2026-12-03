# The region's session environment, such as China's Node and npm mirrors
# (docs/regions.md).
environment="$SIGMAOS_PATH/default/regions/$(sigmaos-region)/environment.conf"
if [[ -f $environment ]]; then
  install -D -m 644 "$environment" /etc/environment.d/60-sigmaos-region.conf
else
  rm -f /etc/environment.d/60-sigmaos-region.conf
fi
