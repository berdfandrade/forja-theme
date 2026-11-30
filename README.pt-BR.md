# Forja

*[Read in English](README.md)*

Tema escuro para Cinnamon e GNOME que junta o **calor do Warp** (fundo carvão quente, texto creme, paleta quase monocromática) com a **precisão do Vercel** (bordas feitas com sombra, cantos de 6px, tipografia Geist, anel de foco azul).

## Instalar

```bash
git clone https://github.com/berdfandrade/forja-theme.git ~/.themes/Forja
~/.themes/Forja/apply.sh
```

O `apply.sh`:
- cria um link de `~/.config/gtk-4.0/gtk.css` para o CSS do libadwaita, fazendo backup do seu arquivo anterior
- no Cinnamon, aplica os temas GTK, de janela e do desktop; no GNOME, o tema GTK3 e, se a extensão **User Themes** existir, o do Shell
- define `color-scheme` como escuro e põe os botões da janela à direita
- no Cinnamon, instala e ativa a extensão `forja-shadows`, que dá às janelas uma sombra grande e suave, no estilo Apple (o tema sozinho não alcança as sombras do Muffin)
- usa Geist / Geist Mono se estiverem instaladas ([vercel.com/font](https://vercel.com/font))

Opcional, no Cinnamon: `./layout.sh` monta o painel do design (inferior, 44px, "◆ Menu", lista de janelas, relógio à direita) e salva o layout atual. `./layout.sh --restore` desfaz.

Para remover: `./uninstall.sh`.

## Paleta

| Token | Valor | Uso |
|---|---|---|
| bg | `#121110` | janelas, header bars |
| view | `#171615` | listas, campos de texto |
| sidebar | `#0e0d0c` | barras laterais, top bar |
| surface | `#1c1b19` | popovers, diálogos, menus |
| card | `#333230` | grupos de linhas (configurações, listas em frame) |
| button | `#353534` | botões (Earth Gray do Warp) |
| fg | `#faf9f6` | texto principal (Warm Parchment) |
| fg2 / fg3 | `#afaeac` / `#868584` | texto secundário / terciário |
| border | `rgba(226,226,226,.12)` | bordas e anéis |
| accent | `#ede9e0` em `#171615` | botão principal, switches, seleção |
| focus | `#2e8bff` | anel de foco |
| erro | `#ff5b4f` | Ship Red do Vercel |
| controles da janela | `#e41d91` · `#0a72ef` · `#ff5b4f` | minimizar · maximizar · fechar (cinza `#3a3937` sem foco) |

## Observações

- **GTK4/libadwaita** só aceita recoloração, por isso o tema dele fica em `~/.config/gtk-4.0/gtk.css`. Os tokens estão nas duas sintaxes: variáveis CSS (libadwaita 1.6+) e `@define-color` (versões anteriores).
- **GTK3** usa o Adwaita-dark que vem dentro do GTK como base e sobrescreve os widgets principais.
- **Shell** importa a folha padrão do GNOME e sobrescreve por cima. O instalador ajusta o import para GNOME 45 e anteriores.
- O tema não foi testado numa sessão GNOME real. Se algo ficar estranho numa versão específica, o arquivo a ajustar é o `gnome-shell/gnome-shell.css`.

## Cinnamon (design do Figma "Forja — tema Cinnamon")

- **Botões da janela à direita**, na ordem minimizar · maximizar · fechar, em bolinhas de 14px. O ícone escuro aparece no hover. O `apply.sh` define o layout `:minimize,maximize,close`.
- **Bordas das janelas:** no Cinnamon 6.x o Muffin desenha a moldura com o CSS do **GTK3** (`.default-decoration`, `.titlebutton`), então a barra de título (29px, como o Dracula-slim; título centralizado, cantos de 10px) só aparece com o tema GTK = Forja. A pasta `metacity-1/` só é usada por Metacity/Marco.
- **Menos linhas:** sem separador sob a barra de título, sem linha ao lado da barra lateral e sem contorno nos grupos de linhas; o preenchimento separa as partes.
- **Menu principal:** o Cinnamon 6 usa as classes `appmenu-*`. O botão do painel tem estilo próprio (`.menu-cinnamon-org-applet`).
- **Painel do design:** inferior, 44px, com "◆ Menu", lista de janelas e relógio. Altura, posição e applets são configurações do Cinnamon, não do tema. As pílulas de 30px (margem de 7px) valem só em `.panel-bottom`.
- **Cache do Muffin:** depois de editar `gtk-3.0/gtk.css`, reinicie o Cinnamon (Ctrl+Alt+Esc) para ver a mudança na moldura.
- **Fonte:** o St não aceita lista de fontes entre aspas, por isso `stage` usa `Geist, Inter, Ubuntu, sans-serif` sem aspas.
