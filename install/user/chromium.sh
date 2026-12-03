# Chrome ships in the base packages, so it never goes through
# sigmaos-install-browser, and fresh installs mark every migration as already
# applied. /etc/skel gives it its flags, but the native messaging hosts the
# bundled extensions talk to have to be registered here.
sigmaos-install-chromium-copy-url
sigmaos-install-chromium-ytdlp
