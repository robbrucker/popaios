# PopAI OS

AI integrated into your Pop!_OS desktop. Press a hotkey, ask a question, get an answer.

Built for Pop!_OS with COSMIC desktop and powered by Claude via [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

## What it does

- **Super+Shift+A** opens a floating prompt window
- Type your question, hit Enter
- Claude thinks, then shows the response in a scrollable window
- Question history is saved locally

## Requirements

- Pop!_OS 24.04+ with COSMIC desktop
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and authenticated
- `zenity` and `libnotify-bin` (installed automatically or via `sudo apt-get install -y zenity libnotify-bin`)

## Install

```bash
git clone https://github.com/robbrucker/popaios.git
cd popaios
chmod +x install.sh
./install.sh
```

Log out and back in (or restart `cosmic-comp`) for the keyboard shortcut to take effect.

## Uninstall

```bash
./uninstall.sh
```

## Configuration

Edit `~/.config/popaios/config`:

```bash
# Model to use (sonnet, opus, haiku)
MODEL="sonnet"

# System prompt for the AI
SYSTEM_PROMPT="You are a helpful AI assistant..."
```

## Usage

- **Super+Shift+A** — open the AI prompt from anywhere
- **`popaios-ask`** — run from terminal
- History saved at `~/.local/share/popaios/history`

## License

MIT
