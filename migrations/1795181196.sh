echo "Relink agent skills for the sigmaos-diagnose-crash rename"

# diagnose-crash became sigmaos-diagnose-crash. Relinking drops the links to
# the old name and adds the new one.
"$SIGMAOS_PATH/bin/sigmaos-agent-skills-link"
