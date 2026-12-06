# Capture and Sharing

Read this before taking screenshots or screen recordings, extracting text from
the screen, or sharing files with other machines.

## Screenshots

```bash
sigmaos screenshot                            # Interactive smart-region flow
sigmaos capture screenshot region             # Select a region
sigmaos capture screenshot windows            # Pick a window
sigmaos capture screenshot fullscreen save    # Full screen, straight to disk (no editor)
sigmaos capture screenshot scroll             # Capture and stitch a scrolling region
sigmaos screenshot --editor=overlay           # Opt into annotation before output
```

The first argument picks the Omasnap mode (`smart|region|windows|fullscreen|scroll`). By default, a capture saves to disk, copies to the clipboard, and shows a notification with the shot's thumbnail and Open and Edit buttons. Use its Edit button to annotate, or pass `--editor=overlay` or `--editor=window` to edit before output. A second argument of `copy` or `save` sends the screenshot straight to that destination. Saved screenshots land in `~/Pictures/Screenshots` by default (override with `OMASNAP_SCREENSHOT_DIR`; the legacy `SIGMAOS_SCREENSHOT_DIR` is also honored by the SigmaOS command). Set `[output] autosave = false` in `~/.config/omasnap/omasnap.conf` to disable automatic saving; captures are then only copied and shown in a 10-second preview.

## Screen Recording

```bash
sigmaos screenrecord --fullscreen             # Start recording the full screen
# ...exercise whatever you want on film...
sigmaos screenrecord --stop-recording         # Stop; prints the saved path
```

Optional flags: `--with-desktop-audio`, `--with-microphone-audio`,
`--with-webcam` (plus `--webcam-device=` and `--webcam-size=`), and
`--resolution=<size>`. Without `--fullscreen` a region picker opens first.
Recordings land in the configured Videos directory (override with
`SIGMAOS_SCREENRECORD_DIR`). Resize a live webcam overlay with
`sigmaos capture webcam resize <smaller|larger|reset|small|medium|large>`.

If recording fails to start, rerun with `SIGMAOS_SCREENRECORD_DEBUG=true` to
collect a log at `$XDG_RUNTIME_DIR/sigmaos-screenrecord.log` (or `${XDG_STATE_HOME:-$HOME/.local/state}/sigmaos/sigmaos-screenrecord.log` without a session runtime directory) worth attaching to a bug
report.

## Text Capture (OCR)

```bash
sigmaos capture text    # Select a region; extracted text goes to the clipboard
sigmaos capture qr      # Select a QR code; its contents go to the clipboard
```

## Sharing Files

```bash
sigmaos share clipboard               # Share the clipboard via LocalSend
sigmaos share file <path...>          # Share files with nearby devices
sigmaos share folder <path>           # Share a folder

sigmaos tailscale send <machine> [file...]    # Taildrop to a tailnet machine (picker without files)
sigmaos tailscale receive [--once] [directory]  # Save incoming Taildrop files
```

Shrink large captures before sharing them:

```bash
sigmaos transcode [input] [format] [resolution]   # Re-encode pictures/videos for sharing (picker without input)
```
