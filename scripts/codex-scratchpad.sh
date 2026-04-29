#!/bin/bash
# Check if already running, if so, just toggle. Otherwise, start it.
if hyprctl clients | grep -q "class: codex-scratchpad"; then
    hyprctl dispatch togglespecialworkspace codex
else
    hyprctl dispatch exec "[workspace special:codex;float;size 1200 800;center] kitty --class codex-scratchpad -e codex"
fi
