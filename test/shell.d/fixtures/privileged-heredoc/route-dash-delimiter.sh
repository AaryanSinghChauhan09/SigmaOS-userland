if true; then
  cat <<-EOF | sudo tee /etc/sigmaos/indented.conf >/dev/null
	helper=$HOME/.local/share/sigmaos/bin/sigmaos-agent
	EOF
fi
