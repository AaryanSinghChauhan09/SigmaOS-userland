echo "Load SigmaOS's shell setup on Apple Silicon"

# sigmaos-settings skipped every etc-override on Apple Silicon, including the
# /etc/skel/.bashrc that sources default/bash/rc, so Mac accounts were created
# with Arch's stock ~/.bashrc and none of SigmaOS's aliases, functions or env.
if ! sigmaos-hw-aarch64-apple; then
  exit 0
fi

bashrc="$HOME/.bashrc"

# A bashrc that already loads SigmaOS's, or one kept in a dotfiles repo, is the
# user's own to keep.
if [[ -L $bashrc ]] || { [[ -f $bashrc ]] && grep -q 'default/bash/rc' "$bashrc"; }; then
  exit 0
fi

# Back up under a name nothing else holds, so an earlier ~/.bashrc.bak survives.
if [[ -f $bashrc ]]; then
  backup=$(mktemp "$bashrc.bak.XXXXXX")
  cp -a "$bashrc" "$backup"
  echo "Your previous ~/.bashrc is saved as ~${backup#"$HOME"}"
fi

cp -f "$SIGMAOS_PATH/default/bashrc" "$bashrc"
