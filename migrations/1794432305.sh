echo "Give the Acer Aspire 16 AI (A16-11M) working speakers and microphones"

# See install/hardware/acer/fix-acer-aspire-16-ai-speakers.sh. The sound card
# comes with linux-sigmaos-dtbs' Aspire 16 AI tree, so it comes up from the
# next boot. Migrations run once per user, so a later user finds the package
# installed and leaves the machine as it is.
if ! sigmaos-hw-aarch64-qualcomm || ! sigmaos-hw-match "Aspire A16-11M" || sigmaos-pkg-present acer-aspire-16-ai-audio; then
  exit 0
fi

sigmaos-pkg-add acer-aspire-16-ai-audio
sigmaos-state set reboot-required
