#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"

dconf load /org/gnome/settings-daemon/plugins/media-keys/ < "$DIR/media-keys.dconf"
dconf load /org/gnome/shell/extensions/tiling-assistant/ < "$DIR/tiling-assistant.dconf"
dconf load /org/gnome/mutter/ < "$DIR/mutter.dconf"
dconf load /org/gnome/desktop/wm/keybindings/ < "$DIR/wm-keybindings.dconf"
dconf load /org/freedesktop/ibus/general/hotkey/ < "$DIR/ibus-hotkey.dconf"

if [ -f "$DIR/run-or-raise.dconf" ]; then
  dconf load /org/gnome/shell/extensions/run-or-raise/ < "$DIR/run-or-raise.dconf"
fi

mkdir -p ~/.config/run-or-raise
cp "$DIR/run-or-raise-shortcuts.conf" ~/.config/run-or-raise/shortcuts.conf

echo "Done. You may need to log out and back in for some settings to apply."
