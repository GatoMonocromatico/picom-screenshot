# picom-screenshot

> Clean selection screenshots with picom effects temporarily disabled

Taking screenshots while picom is running can produce artifacts — inactive window dimming and background blur bleed into the captured image. This script disables those effects for the duration of the screenshot, captures your selection, copies it directly to the clipboard, then restores the original picom settings on exit.

## Features

- Temporarily disables `inactive-opacity` and `blur-method` in your picom config before capturing
- Restores the original config automatically on exit, even if the screenshot is cancelled
- Captures an interactive region selection via `maim`
- Copies the result straight to the clipboard as `image/png` via `xclip`
- Zero leftover state — the `trap` on `EXIT` ensures cleanup always runs

## Requirements

- Linux with X11
- [picom](https://github.com/yshui/picom) compositor with a config at `~/.config/picom/picom.conf`
- [maim](https://github.com/naelstrof/maim) — screenshot utility
- [xclip](https://github.com/astrand/xclip) — clipboard tool

## Installation

```bash
./install.sh
```

Or manually:

```bash
cp screenshot ~/.local/bin/screenshot
chmod +x ~/.local/bin/screenshot
```

Make sure `~/.local/bin` is on your `PATH`.

## Usage

Run the script, then drag to select a region:

```bash
screenshot
```

The captured image is placed on the clipboard. Paste it anywhere with `Ctrl+V`.

Bind it to a key in your window manager for the smoothest workflow. Example for i3:

```
bindsym Print exec --no-startup-id screenshot
```

## License

MIT
