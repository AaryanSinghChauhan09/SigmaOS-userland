echo "Move Elsewhen, the world clock, into SigmaOS as sigmaos.elsewhen"

# The widget keeps its entry, and with it the cities and settings stored there.
config_file="$HOME/.config/sigmaos/shell.json"
if [[ -s $config_file ]]; then
  tmp=$(mktemp)
  jq '
    def rename:
      if . == "AaryanSinghChauhan09.elsewhen" then "sigmaos.elsewhen"
      elif type == "object" and .id == "AaryanSinghChauhan09.elsewhen" then .id = "sigmaos.elsewhen"
      end;

    if (.bar.layout | type) == "object" then .bar.layout |= map_values(if type == "array" then map(rename) end) end
    | if (.bar.centerAnchor | type) == "string" then .bar.centerAnchor |= rename end
    | if (.plugins | type) == "array" then .plugins |= map(rename) end
    | if (.disabledPlugins | type) == "array" then .disabledPlugins |= map(rename) end
  ' "$config_file" >"$tmp"
  mv "$tmp" "$config_file"
fi

# Dev checkouts found the packaged plugin through this link; one the user made
# elsewhere is left alone.
user_plugin="$HOME/.config/sigmaos/plugins/AaryanSinghChauhan09.elsewhen"
if [[ -L $user_plugin && $(readlink "$user_plugin") == /usr/share/sigmaos/* ]]; then
  rm "$user_plugin"
fi

rm -rf "${XDG_CACHE_HOME:-$HOME/.cache}/AaryanSinghChauhan09-elsewhen"

sigmaos-pkg-drop elsewhen
