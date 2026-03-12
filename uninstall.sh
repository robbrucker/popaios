#!/usr/bin/env bash
#
# PopAI OS — Uninstaller
#

set -euo pipefail

INSTALL_DIR="$HOME/.local/bin"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/popaios"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/popaios"
DESKTOP_DIR="$HOME/.local/share/applications"
SHORTCUT_DIR="$HOME/.config/cosmic/com.system76.CosmicSettings.Shortcuts/v1"

echo "=== PopAI OS Uninstaller ==="
echo ""

rm -f "$INSTALL_DIR/popaios-ask"
echo "Removed $INSTALL_DIR/popaios-ask"

rm -f "$DESKTOP_DIR/popaios-ask.desktop"
echo "Removed desktop entry"

rm -f "$SHORTCUT_DIR/custom" "$SHORTCUT_DIR/system_actions"
echo "Removed COSMIC shortcuts"

echo ""
read -rp "Remove config and history? [y/N] " answer
if [[ "$answer" =~ ^[Yy]$ ]]; then
    rm -rf "$CONFIG_DIR" "$DATA_DIR"
    echo "Removed config and history"
else
    echo "Kept config at $CONFIG_DIR"
    echo "Kept history at $DATA_DIR"
fi

echo ""
echo "=== Uninstall complete ==="
echo "You may need to log out and back in for shortcut removal to take effect."
