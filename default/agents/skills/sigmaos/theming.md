# Themes, Backgrounds, and Fonts

Read this before changing themes, backgrounds, fonts, theme colors, app icons, or the boot screen.
Making a new theme follows the sigmaos-make-theme skill.

## Theme Commands

```bash
sigmaos theme list              # Show available themes
sigmaos theme current           # Show current theme
sigmaos theme set <name>        # Apply theme ("Tokyo Night" and "tokyo-night" both work)
sigmaos theme bg next           # Cycle background
sigmaos theme bg set <path>     # Use any image or video as the background
sigmaos theme bg intro <enable|disable>  # Background intros
sigmaos theme install <url>     # Install from git repo
```

Additional user backgrounds for any theme (stock or custom) go in
`~/.config/sigmaos/backgrounds/<theme-slug>/`.

A theme installed from a git repo keeps everything but what runs code: its
`*.lua`, terminal configs, and `vscode.json` are regenerated from its
`colors.toml` instead, and named on stderr.

To change how SigmaOS themes an app for every theme, write the template rather
than the theme: `~/.config/sigmaos/themed/<config-name>.tpl` overrides the
built-in one. See `docs/theming.md` in the SigmaOS repo.

## Customizing a Stock Theme

Never edit stock themes under `/usr/share/sigmaos/themes/` — changes are lost
on update. Two safe options:

**Overlay (preferred for small tweaks):** create a user theme directory with
the SAME slug containing only the files you want to change. When the theme is
applied, the stock theme is copied first and your files win on top:

```bash
mkdir -p ~/.config/sigmaos/themes/catppuccin
cp /usr/share/sigmaos/themes/catppuccin/colors.toml ~/.config/sigmaos/themes/catppuccin/
# Edit the copied colors.toml, then re-apply:
sigmaos theme set catppuccin
```

**Fork:** copy the whole stock theme under a new name for a fully independent
variant:

```bash
cp -r /usr/share/sigmaos/themes/catppuccin ~/.config/sigmaos/themes/catppuccin-custom
# Edit ~/.config/sigmaos/themes/catppuccin-custom/, then:
sigmaos theme set catppuccin-custom
```

## Fonts

```bash
sigmaos font list               # Available fonts
sigmaos font current            # Current font
sigmaos font set <name>         # Change the monospace font used everywhere
sigmaos font cjk [jp|kr|sc|tc|hk|default]  # Glyph forms for Chinese, Japanese, and Korean text
```

`sigmaos font list` shows installed Nerd Fonts; a new one comes from the menu's Install > Style > Font, or `sigmaos install font <display-name> <package> <family>`.

## App Icons

Icon sets are chosen apart from themes:

```bash
sigmaos icons list
sigmaos icons set <name>
sigmaos icons install <git-repo-url>
```

## Boot Screen and Branding

```bash
sigmaos plymouth set by theme <theme>     # Style the boot and disk-unlock screen from a theme
sigmaos plymouth reset                    # Back to SigmaOS's own
sigmaos branding about <image|text|reset> # The logo shown by About (sigmaos launch about)
sigmaos branding screensaver <image|text|reset>
```
