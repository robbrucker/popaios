#!/usr/bin/env bash
#
# PopAI OS — Installer
# Sets up the global AI hotkey (Super+Shift+A) on Pop!_OS with COSMIC desktop
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.local/bin"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/popaios"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/popaios"
DESKTOP_DIR="$HOME/.local/share/applications"
SHORTCUT_DIR="$HOME/.config/cosmic/com.system76.CosmicSettings.Shortcuts/v1"
SYSTEM_ACTIONS_DIR="$SHORTCUT_DIR"

echo "=== PopAI OS Installer ==="
echo ""

# Check dependencies
echo "[1/5] Checking dependencies..."

missing=()
command -v zenity      >/dev/null 2>&1 || missing+=("zenity")
command -v notify-send >/dev/null 2>&1 || missing+=("libnotify-bin")
command -v claude      >/dev/null 2>&1 || missing+=("claude (Claude Code CLI)")

if [[ ${#missing[@]} -gt 0 ]]; then
    echo "  Missing: ${missing[*]}"
    echo ""
    echo "  Install system packages with:"
    echo "    sudo apt-get install -y zenity libnotify-bin"
    echo ""
    echo "  Claude Code CLI must be installed separately."
    echo "  See: https://docs.anthropic.com/en/docs/claude-code"
    exit 1
fi
echo "  All dependencies found."

# Install script
echo "[2/5] Installing popaios-ask to $INSTALL_DIR..."
mkdir -p "$INSTALL_DIR"
cp "$SCRIPT_DIR/popaios-ask" "$INSTALL_DIR/popaios-ask"
chmod +x "$INSTALL_DIR/popaios-ask"
echo "  Done."

# Create default config
echo "[3/5] Creating config..."
mkdir -p "$CONFIG_DIR" "$DATA_DIR"
if [[ ! -f "$CONFIG_DIR/config" ]]; then
    cat > "$CONFIG_DIR/config" << 'EOF'
# PopAI OS Configuration
# Model to use (sonnet, opus, haiku)
MODEL="sonnet"

# System prompt for the AI
SYSTEM_PROMPT="You are a helpful AI assistant integrated into the user's desktop. Be concise and direct. Format responses for readability in a GUI window."
EOF
    echo "  Created $CONFIG_DIR/config"
else
    echo "  Config already exists, skipping."
fi

# Install .desktop file
echo "[4/5] Installing desktop entry..."
mkdir -p "$DESKTOP_DIR"
cat > "$DESKTOP_DIR/popaios-ask.desktop" << EOF
[Desktop Entry]
Name=PopAI OS — Ask AI
Comment=Ask AI anything with a global hotkey
Exec=$INSTALL_DIR/popaios-ask
Icon=dialog-information
Terminal=false
Type=Application
Categories=Utility;
Keywords=ai;ask;claude;popaios;
EOF
echo "  Done."

# Set up COSMIC keyboard shortcut (Super+Shift+A)
# Super+A is already bound to AppLibrary in COSMIC defaults
echo "[5/5] Setting up keyboard shortcut (Super+Shift+A)..."
mkdir -p "$SHORTCUT_DIR"

EXEC_CMD="$INSTALL_DIR/popaios-ask"

# COSMIC custom shortcuts override file
# Uses same RON format as /usr/share/cosmic/.../defaults
# This adds a new binding and a corresponding system action
cat > "$SHORTCUT_DIR/custom" << EOF
{
    (modifiers: [Super, Shift], key: "a"): System(PopAI),
}
EOF

# Add PopAI as a system action that launches our script
cat > "$SHORTCUT_DIR/system_actions" << EOF
{
    PopAI: "$EXEC_CMD",
}
EOF

echo "  Bound Super+Shift+A -> popaios-ask"
echo "  NOTE: You may need to log out and back in, or restart cosmic-comp"
echo "        for the shortcut to take effect."
echo ""
echo "=== Installation complete! ==="
echo ""
echo "Usage:"
echo "  - Press Super+Shift+A to open the AI prompt"
echo "  - Or run 'popaios-ask' from a terminal"
echo "  - Edit config at: $CONFIG_DIR/config"
echo "  - View history at: $DATA_DIR/history"
