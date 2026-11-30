#!/usr/bin/env bash
# Forja — ativa o tema (clone em ~/.themes/Forja e rode ./apply.sh)
set -euo pipefail

DESKTOP="${XDG_CURRENT_DESKTOP:-}"
THEME_DIR="$(cd "$(dirname "$0")" && pwd)"

# GTK4/libadwaita só lê ~/.config/gtk-4.0/gtk.css: liga ao CSS do tema (backup do arquivo anterior)
GTK4_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-4.0"
mkdir -p "$GTK4_DIR"
if [ -e "$GTK4_DIR/gtk.css" ] && [ ! -L "$GTK4_DIR/gtk.css" ] && [ ! -e "$GTK4_DIR/gtk.css.bak-forja" ]; then
  mv "$GTK4_DIR/gtk.css" "$GTK4_DIR/gtk.css.bak-forja"
fi
ln -sfn "$THEME_DIR/gtk-4.0/gtk.css" "$GTK4_DIR/gtk.css"

if echo "$DESKTOP" | grep -qi cinnamon; then
  gsettings set org.cinnamon.desktop.interface gtk-theme 'Forja'
  gsettings set org.x.apps.portal color-scheme 'prefer-dark' 2>/dev/null || true
  gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' 2>/dev/null || true
  gsettings set org.cinnamon.theme name 'Forja'
  gsettings set org.cinnamon.desktop.wm.preferences theme 'Forja'
  gsettings set org.cinnamon.desktop.wm.preferences button-layout ':minimize,maximize,close'
  gsettings set org.cinnamon.desktop.wm.preferences titlebar-font 'Geist Medium 10' 2>/dev/null || true
  # Sombras suaves das janelas: só uma extensão alcança as sombras do Muffin
  EXT=forja-shadows@berdfandrade
  mkdir -p "$HOME/.local/share/cinnamon/extensions"
  ln -sfn "$THEME_DIR/cinnamon-extension/$EXT" "$HOME/.local/share/cinnamon/extensions/$EXT"
  python3 -I - "$EXT" <<'PY'
import ast, subprocess, sys
cur = ast.literal_eval(subprocess.check_output(["gsettings", "get", "org.cinnamon", "enabled-extensions"], text=True).replace("@as ", ""))
if sys.argv[1] not in cur:
    subprocess.check_call(["gsettings", "set", "org.cinnamon", "enabled-extensions", repr(cur + [sys.argv[1]])])
PY
  echo "✓ Cinnamon: tema GTK e do desktop (painel, menu, applets) aplicados."
else
  gsettings set org.gnome.desktop.interface gtk-theme 'Forja'
  gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
  if command -v gnome-shell >/dev/null 2>&1; then
    V="$(gnome-shell --version | grep -oE '[0-9]+' | head -n1)"
    [ -n "$V" ] && [ "$V" -lt 46 ] && \
      sed -i 's#gnome-shell-dark\.css#gnome-shell.css#' "$HOME/.themes/Forja/gnome-shell/gnome-shell.css"
  fi
  if gsettings list-schemas | grep -q org.gnome.shell.extensions.user-theme; then
    gsettings set org.gnome.shell.extensions.user-theme name 'Forja'
    echo "✓ GNOME: tema GTK e do Shell aplicados."
  else
    echo "✓ GNOME: tema GTK aplicado. Instale a extensão User Themes para o Shell."
  fi
fi

# Botões à direita (minimizar · maximizar · fechar) também nos apps que desenham a própria barra (GTK3/GTK4)
gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close' 2>/dev/null || true
mkdir -p "$HOME/.config/gtk-3.0"
INI="$HOME/.config/gtk-3.0/settings.ini"
if [ -f "$INI" ] && grep -q '^gtk-decoration-layout' "$INI"; then
  sed -i 's/^gtk-decoration-layout=.*/gtk-decoration-layout=:minimize,maximize,close/' "$INI"
elif [ -f "$INI" ] && grep -q '^\[Settings\]' "$INI"; then
  sed -i '/^\[Settings\]/a gtk-decoration-layout=:minimize,maximize,close' "$INI"
else
  printf '[Settings]\ngtk-decoration-layout=:minimize,maximize,close\n' >> "$INI"
fi

if fc-list 2>/dev/null | grep -qi 'Geist'; then
  gsettings set org.gnome.desktop.interface font-name 'Geist 11' 2>/dev/null || true
  echo "$DESKTOP" | grep -qi cinnamon && gsettings set org.cinnamon.desktop.interface font-name 'Geist 11'
fi
echo "Reabra os apps para ver o tema."
