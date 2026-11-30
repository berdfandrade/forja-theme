# Forja

*[Leia em português](README.pt-BR.md)*

A warm dark theme for **Cinnamon** and GNOME. It pairs the **warmth of Warp** (charcoal backgrounds, cream text, an almost monochrome palette) with the **precision of Vercel** (shadow-drawn edges, 6px corners, Geist type, a blue focus ring).

![A settings window in Forja: slim titlebar with magenta, blue and red dots on the right, a dark sidebar, a card of rows with cream switches, a flat text field and Cancel / Remove / Apply buttons](screenshots/settings.png)

## What it covers

| Part | Files | What you get |
|---|---|---|
| Cinnamon desktop | `cinnamon/cinnamon.css` | Panel, applets, main menu, window list, notifications, OSDs, calendar, dialogs, Alt-Tab |
| Window frames and GTK3 apps | `gtk-3.0/gtk.css` | Slim 29px titlebar with a centered title and minimize · maximize · close dots on the right; GTK3 widgets |
| GTK4 / libadwaita | `gtk-4.0/gtk.css` | Recolored libadwaita: cards, buttons, window controls |
| GNOME Shell | `gnome-shell/gnome-shell.css` | Top bar, menus, notifications (untested on a real GNOME session) |
| Window shadows | `cinnamon-extension/forja-shadows@berdfandrade` | Large, soft, Apple-like drop shadows (Cinnamon extension: themes can't reach Muffin's shadows) |
| Metacity / Marco | `metacity-1/` | The same round controls for window managers that still read Metacity themes |

## Install

```bash
git clone https://github.com/berdfandrade/forja-theme.git ~/.themes/Forja
~/.themes/Forja/apply.sh
```

`apply.sh`:
- links `~/.config/gtk-4.0/gtk.css` to the libadwaita stylesheet and backs up the file that was there
- on Cinnamon, sets the GTK, window and desktop themes; on GNOME, the GTK3 theme and, if the **User Themes** extension is installed, the Shell theme
- switches `color-scheme` to dark and puts the window buttons on the right
- on Cinnamon, installs and enables the `forja-shadows` extension for soft window shadows
- uses Geist / Geist Mono when they are installed ([vercel.com/font](https://vercel.com/font))

Optional, on Cinnamon: `./layout.sh` builds the panel from the design (bottom, 44px, "◆ Menu", window list, clock on the right) and saves your current layout first. `./layout.sh --restore` puts it back.

To remove everything: `./uninstall.sh`.

![Cinnamon's own Themes window with the Forja frame](screenshots/cinnamon-settings.png)

![A Forja notification: dark surface, hairline border, 12px corners](screenshots/notification.png)

## Palette

| Token | Value | Used for |
|---|---|---|
| bg | `#121110` | windows, header bars |
| view | `#171615` | lists, text fields |
| sidebar | `#0e0d0c` | sidebars, panel |
| surface | `#1c1b19` | popovers, dialogs, menus |
| card | `#333230` | grouped rows (settings pages, lists inside frames) |
| button | `#353534` | buttons (Warp's Earth Gray) |
| fg | `#faf9f6` | main text (Warm Parchment) |
| fg2 / fg3 | `#afaeac` / `#868584` | secondary / tertiary text |
| border | `rgba(226,226,226,.12)` | edges and rings |
| accent | `#ede9e0` on `#171615` | primary button, switches, selection |
| focus | `#2e8bff` | focus ring |
| error | `#ff5b4f` | Vercel's Ship Red |
| window controls | `#e41d91` · `#0a72ef` · `#ff5b4f` | minimize · maximize · close (gray `#3a3937` on inactive windows) |

## Notes for Cinnamon 6

- **Fewer lines, softer shadows.** No separator under the titlebar, no line beside the sidebar and no outline around grouped rows: fills tell the parts apart. Window shadows come from the `forja-shadows` extension, because Muffin draws them in the compositor.
- **Window frames come from GTK3.** Muffin draws server-side frames with the GTK3 stylesheet (`.default-decoration`, `.titlebutton`), so the Forja titlebar only shows when the GTK theme is Forja. Muffin keeps the stylesheet cached, so after editing `gtk-3.0/gtk.css` restart Cinnamon (Ctrl+Alt+Esc) to see the change.
- **Main menu classes.** Cinnamon 6 renamed the menu classes to `appmenu-*`. The panel's menu button is styled through the per-applet class `.menu-cinnamon-org-applet`.
- **Panel size is a setting, not CSS.** The 30px pills from the design (7px above and below) only apply inside `.panel-bottom`, so a thin top panel is never squeezed.
- **Font lists without quotes.** Cinnamon's St rejects a quoted font list and falls back to the default font, so `stage` uses `Geist, Inter, Ubuntu, sans-serif`.

## Design

The Cinnamon version follows the Figma file "Forja — tema Cinnamon": a desktop mockup plus components for the titlebar, window controls (default, hover, pressed, inactive), buttons (default, primary, destructive), switch, entry and menu item.

## License

MIT
