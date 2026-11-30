#!/usr/bin/env bash
# Forja — remove o tema e volta ao Adwaita
set -euo pipefail
GTK4_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-4.0"

[ -L "$GTK4_DIR/gtk.css" ] && rm "$GTK4_DIR/gtk.css"
[ -f "$GTK4_DIR/gtk.css.bak-forja" ] && mv "$GTK4_DIR/gtk.css.bak-forja" "$GTK4_DIR/gtk.css"
# Painel do design: volta ao layout salvo, se houver
[ -d "${XDG_CONFIG_HOME:-$HOME/.config}/forja/panel-backup" ] && "$HOME/.themes/Forja/layout.sh" --restore
rm -rf "$HOME/.themes/Forja"

if command -v gsettings >/dev/null 2>&1; then
  gsettings reset org.gnome.desktop.interface gtk-theme
  if gsettings list-schemas | grep -qx org.cinnamon.theme; then
    gsettings reset org.cinnamon.desktop.interface gtk-theme
    gsettings reset org.cinnamon.desktop.wm.preferences theme
    gsettings reset org.cinnamon.theme name
  fi
  gsettings list-schemas | grep -q 'org.gnome.shell.extensions.user-theme' && \
    gsettings reset org.gnome.shell.extensions.user-theme name
fi
echo "✓ Forja removido."
