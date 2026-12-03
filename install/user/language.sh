# A language the install media preset (/etc/sigmaos/language) becomes this
# user's desktop language; the system step generated its locale.
code=
[[ -r /etc/sigmaos/language ]] && read -r code </etc/sigmaos/language
if [[ -n $code ]]; then
  "$SIGMAOS_PATH/bin/sigmaos-language" seed "$code" || echo "Could not set the preset language $code" >&2
fi
