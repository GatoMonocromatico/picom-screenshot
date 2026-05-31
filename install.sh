#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="$HOME/.local/bin"
SCRIPT_NAME="screenshot"

for cmd in maim xclip; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "Error: '$cmd' is not installed. Please install it and re-run." >&2
        exit 1
    fi
done

mkdir -p "$INSTALL_DIR"
cp "$SCRIPT_NAME" "$INSTALL_DIR/$SCRIPT_NAME"
chmod +x "$INSTALL_DIR/$SCRIPT_NAME"

echo "Installed to $INSTALL_DIR/$SCRIPT_NAME"

if ! echo "$PATH" | grep -q "$INSTALL_DIR"; then
    echo "Note: $INSTALL_DIR is not on your PATH. Add the following to your shell profile:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
fi
