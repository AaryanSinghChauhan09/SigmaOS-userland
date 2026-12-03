echo "Relink agent skills for the sigmaos-make-* and sigmaos-contribute skills"

# web-game and sigmaos-app became sigmaos-make-game and sigmaos-make-app, and
# sigmaos-make-theme, sigmaos-make-plugin and sigmaos-contribute are new.
# Relinking drops the links to the old names and adds the new ones.
"$SIGMAOS_PATH/bin/sigmaos-agent-skills-link"
