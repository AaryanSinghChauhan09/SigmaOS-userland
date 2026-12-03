echo "Remove the launchers of local image, video and music models"

# Image, video and music models no longer get a launcher of their own: Fantasi
# lists them itself. The sync takes away the ones made before that, and leaves
# the coding models' alone. Without sigmaos-local-ai no model can be read.
if sigmaos-cmd-present sigmaos-local-ai; then
  sigmaos-models-launchers
fi
