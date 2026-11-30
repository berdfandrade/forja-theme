#!/usr/bin/env bash
# Forja — painel do design (Cinnamon): inferior, 44px, "◆ Menu", lista de janelas, relógio à direita.
#   ./layout.sh            aplica (salva o layout atual na primeira vez)
#   ./layout.sh --restore  volta ao layout salvo
set -euo pipefail

BACKUP="${XDG_CONFIG_HOME:-$HOME/.config}/forja/panel-backup"
SPICES="${XDG_CONFIG_HOME:-$HOME/.config}/cinnamon/spices"
KEYS=(panels-enabled panels-height enabled-applets panel-zone-icon-sizes)

if [ "${1:-}" = "--restore" ]; then
  [ -d "$BACKUP" ] || { echo "Nenhum backup em $BACKUP"; exit 1; }
  for k in "${KEYS[@]}"; do gsettings set org.cinnamon "$k" "$(cat "$BACKUP/$k")"; done
  for f in "$BACKUP"/spices/*/*.json; do
    rel="${f#"$BACKUP/spices/"}"; cp "$f" "$SPICES/$rel"
  done
  rm -rf "$BACKUP"
  echo "✓ Painel restaurado."
  exit 0
fi

if [ ! -d "$BACKUP" ]; then
  mkdir -p "$BACKUP/spices"
  for k in "${KEYS[@]}"; do gsettings get org.cinnamon "$k" > "$BACKUP/$k"; done
  for d in menu@cinnamon.org calendar@cinnamon.org; do
    [ -d "$SPICES/$d" ] && mkdir -p "$BACKUP/spices/$d" && cp "$SPICES/$d"/*.json "$BACKUP/spices/$d/" 2>/dev/null || true
  done
  echo "Layout atual salvo em $BACKUP"
fi

# Applets: menu e lista de janelas à esquerda, relógio no fim da direita.
# Os demais applets (bandeja, som, rede…) ficam onde estão.
APPLETS="$(python3 -I - "$(gsettings get org.cinnamon enabled-applets)" <<'EOF'
import ast, sys
items = [a.split(':') for a in ast.literal_eval(sys.argv[1])]
panel = next((a[0] for a in items if a[3] == 'menu@cinnamon.org'), 'panel1')
ids = [int(a[4]) for a in items if len(a) > 4 and a[4].isdigit()]
if not any(a[3] in ('window-list@cinnamon.org', 'grouped-window-list@cinnamon.org') for a in items):
    left = [a for a in items if a[0] == panel and a[1] == 'left']
    items.append([panel, 'left', str(len(left)), 'window-list@cinnamon.org', str(max(ids, default=0) + 1)])
# cornerbar (mostrar a área de trabalho) continua sendo o último, no canto
right = [a for a in items if a[0] == panel and a[1] == 'right'
         and a[3] not in ('calendar@cinnamon.org', 'cornerbar@cinnamon.org')]
last = max((int(a[2]) for a in right), default=-1)
for a in items:
    if a[3] == 'calendar@cinnamon.org':
        a[0], a[1], a[2] = panel, 'right', str(last + 1)
    elif a[3] == 'cornerbar@cinnamon.org' and a[1] == 'right':
        a[2] = str(max(int(a[2]), last + 2))
print(repr([':'.join(a) for a in items]))
EOF
)"
gsettings set org.cinnamon enabled-applets "$APPLETS"
gsettings set org.cinnamon panels-enabled "['1:0:bottom']"
gsettings set org.cinnamon panels-height "['1:44']"
gsettings set org.cinnamon panel-zone-icon-sizes '[{"panelId": 1, "left": 16, "center": 0, "right": 16}]'

# "◆ Menu" e relógio "dom 29 nov  21:40" (configurações dos applets)
python3 -I - "$SPICES" "$HOME/.themes/Forja/cinnamon/forja-menu.svg" <<'EOF'
import glob, json, os, sys
spices, icon = sys.argv[1], sys.argv[2]
def patch(pattern, values):
    for f in glob.glob(os.path.join(spices, pattern)):
        data = json.load(open(f))
        for k, v in values.items():
            if k in data and isinstance(data[k], dict):
                data[k]['value'] = v
        json.dump(data, open(f, 'w'), indent=4)
patch('menu@cinnamon.org/*.json', {'menu-custom': True, 'menu-icon': icon, 'menu-icon-size': 12, 'menu-label': 'Menu'})
patch('calendar@cinnamon.org/*.json', {'use-custom-format': True, 'custom-format': '%a %d %b  %H:%M'})
EOF

echo "✓ Painel do Forja aplicado. Para desfazer: $0 --restore"
