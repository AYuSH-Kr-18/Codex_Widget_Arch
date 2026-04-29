# Codex Scratchpad Project

This project sets up a high-access terminal scratchpad for Hyprland using the Codex CLI.

## Components

### 1. Main Script
**Location:** `~/.config/hypr/Scripts/codex-scratchpad.sh`
**Purpose:** Handles the logic of starting the scratchpad if it's not running, or toggling it if it is. It uses `hyprctl dispatch exec` with embedded rules for maximum reliability.

### 2. Kitty Configuration
**Location:** `~/.config/hypr/kitty-scratchpad.conf`
**Purpose:** Maps the `ESC` key inside the terminal to hide the scratchpad automatically.

### 3. Hyprland Integration
The following lines are integrated into your main config files:
- **Startup (`startup.conf`):** `exec-once = ~/.config/hypr/Scripts/codex-scratchpad.sh`
- **Keybinds (`keybinds.conf`):** `bind = SUPER CTRL, A, togglespecialworkspace, codex`
- **Window Rules (`windowrules.conf`):** Uses `match:class` syntax to ensure the 1200x800 size and floating status.

## Files in this Directory
- \`scripts/\`: Contains the wrapper script.
- \`config/\`: Contains the specialized Kitty config.
- \`reference/\`: Contains snippets of the lines added to your main Hyprland config files.

## Usage
- **Toggle:** \`CTRL + SUPER + A\`
- **Quick Hide:** Press \`ESC\` while inside the Codex terminal.
