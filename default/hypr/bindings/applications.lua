-- Essential application bindings.
o.bind("SUPER + RETURN", "Terminal", o.launch_terminal())
o.bind("SUPER + SHIFT + RETURN", "Browser", { sigmaos = "browser" })
o.bind("SUPER + SHIFT + F", "File manager", { sigmaos = "files" })
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { sigmaos = "files-cwd" })
o.bind("SUPER + SHIFT + B", "Browser", { sigmaos = "browser" })
o.bind("SUPER + SHIFT + ALT + B", "Browser (private)", { sigmaos = "browser --private" })
o.bind("SUPER + SHIFT + N", "Editor", { sigmaos = "editor" })

if o.preinstalled_bindings_enabled() then
  -- Bindings for preinstalled SigmaOS applications, TUIs, and web apps.
  o.bind("SUPER + ALT + RETURN", "Tmux", { sigmaos = "terminal-tmux" })
  o.bind("SUPER + CTRL + RETURN", "Herdr", { sigmaos = "terminal-herdr" })
  o.bind("SUPER + SHIFT + Q", "Calculator", "omacalc")
  o.bind("XF86Calculator", "Calculator", "omacalc")
  o.bind("SUPER + SHIFT + ALT + M", "Music TUI", { tui = "cliamp", focus = true })
  if o.cmd_present("lazydocker") then
    o.bind("SUPER + SHIFT + D", "Docker", { tui = "sigmaos-launch-docker-tui" })
  end
  o.bind("SUPER + SHIFT + O", "Obsidian", { launch = "obsidian", focus = "^obsidian$" })
  o.bind("SUPER + SHIFT + W", "Omawrite", { launch = "omawrite" })
  o.bind("SUPER + SHIFT + SLASH", "Passwords", { sigmaos = "1password" })

  -- Hotkeys for apps and web apps whose services depend on the region
  -- (docs/regions.md).
  require("default.hypr.require_optional").module("default.hypr.bindings.regions." .. o.region())
end
