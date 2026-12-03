echo "Relink agent skill symlinks to default/agents/skills/sigmaos"

mkdir -p ~/.agents/skills ~/.claude/skills ~/.codex/skills ~/.pi/agent/skills
ln -sfn "$SIGMAOS_PATH/default/agents/skills/sigmaos" ~/.agents/skills/sigmaos
ln -sfn "$SIGMAOS_PATH/default/agents/skills/sigmaos" ~/.claude/skills/sigmaos
ln -sfn "$SIGMAOS_PATH/default/agents/skills/sigmaos" ~/.codex/skills/sigmaos
ln -sfn "$SIGMAOS_PATH/default/agents/skills/sigmaos" ~/.pi/agent/skills/sigmaos
