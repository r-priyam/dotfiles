#!/usr/bin/env bash
set -euo pipefail

REX="${REX_BIN_DIR:+$REX_BIN_DIR/}rex"
command -v "$REX" >/dev/null || REX="/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex"
C=(${1:+-C "$1"})

# Rex renames settings between versions, so skip one it does not know.
s() { "$REX" ${C[@]+"${C[@]}"} do "client.setting.$1" "${@:2}" || echo "rex: skipped $1" >&2; }

s terminal.typography.font value="JetBrainsMono Nerd Font"
s terminal.typography.size value=15.5
s terminal.advanced_fonts.synthesize value=false # font-synthetic-style = false
s terminal.advanced_fonts.smoothing value=true   # font-thicken = true
s terminal.cursor.style value=block
s terminal.cursor.blink value=off
s terminal.keyboard.option value=sends_alt             # macos-option-as-alt = true
s terminal.selection.copy_on_select value=true         # selecting text copies it, like Claude Code
s terminal.selection.play_animation_on_copy value=true # shine across the selection to confirm the copy
s interface.pane_padding.horizontal value=8
s interface.pane_padding.vertical value=8
s interface.inactive_panes.content_opacity value=100 # keep text in unfocused panes readable; Rex still dims their background
s interface.appearance.scheme value=dark # Ayu is a dark theme, so do not follow macOS into light mode
"$REX" ${C[@]+"${C[@]}"} do client.theme.import path="$(cd "$(dirname "$0")" && pwd)/themes/Ayu"
s themes.dark.palette value=Ayu
s notifications.activity.system_notifications value=true
s notifications.macos.terminal_notifications value=true
