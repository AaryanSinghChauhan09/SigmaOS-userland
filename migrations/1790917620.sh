echo "List SigmaOS's aarch64 repository ahead of SigmaOS ARM's on the N1x"

# default/pacman/aarch64/pacman-edge.conf puts [sigmaos] first so SigmaOS's builds
# (its NVIDIA driver among them) win over SigmaOS ARM's. Installs from
# earlier N1x images list it last, where an SigmaOS ARM update could replace
# them. Move the [sigmaos] section in place so other edits to the file survive.
if ! sigmaos-hw-aarch64-n1x; then
  exit 0
fi

conf=/etc/pacman.conf
first_repo=$(grep -E '^\[[^]]+\]' "$conf" | grep -vx '\[options\]' | head -1)

if [[ $first_repo == "[sigmaos]" ]] || ! grep -qx '\[sigmaos\]' "$conf"; then
  exit 0
fi

reordered=$(mktemp)
awk '
  # Split the file into the [sigmaos] section and everything else, then print
  # the section again just before the first repository after [options].
  /^\[[^]]+\]/ { in_sigmaos = ($0 == "[sigmaos]") }
  in_sigmaos { sigmaos = sigmaos $0 "\n"; next }
  { rest[++n] = $0 }
  END {
    sub(/\n+$/, "\n", sigmaos)
    for (i = 1; i <= n; i++) {
      if (!placed && rest[i] ~ /^\[[^]]+\]/ && rest[i] != "[options]") {
        printf "%s\n", sigmaos
        placed = 1
      }
      print rest[i]
    }
  }
' "$conf" >"$reordered"

sudo cp -f "$conf" "$conf.bak"
sudo install -m644 "$reordered" "$conf"
rm -f "$reordered"
