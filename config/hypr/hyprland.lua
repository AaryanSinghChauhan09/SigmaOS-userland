-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- SigmaOS's bootstrap keeps path setup out of this user config.
dofile((os.getenv("SIGMAOS_PATH") or "/usr/share/sigmaos") .. "/default/hypr/bootstrap.lua")

-- Disable all SigmaOS default bindings. Add your own in hypr/bindings.lua.
-- sigmaos_default_bindings = false
--
-- Or disable only bindings for SigmaOS's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- sigmaos_preinstalled_bindings = false
--
-- Disable SigmaOS's default touchpad gestures. Add your own in hypr/input.lua.
-- sigmaos_default_gestures = false

-- Load SigmaOS defaults.
require("default.hypr.sigmaos")

-- Put your personal overrides in these files. They're loaded after SigmaOS's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })
