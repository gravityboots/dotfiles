# gNoct: where everything lives

One palette drives everything. Noctalia renders the templates below every time the theme changes
(palette switch, dark/light switch, Noctalia start).

## 1. Colours: the palette
`~/.config/noctalia/palettes/gNoct Midnight.json`
- `dark` / `light` blocks, Noctalia palette v2 keys: primary, secondary, tertiary, error, surface,
  surface_container, outline_variant, on_*, hover, plus a `terminal` block (16 ANSI + fg/bg/cursor/selection).
- After editing: re-select it in Noctalia Settings > Appearance > Custom Palette (or restart Noctalia)
  so every template re-renders.
- Noctalia derives the in-between shades itself (surface_dim, surface_container_low/high/highest,
  outline, primary_container ...).

## 2. Templates (what turns the palette into app themes)
Registered in `~/.config/noctalia/config.toml` under `[theme.templates.user.gnoct-*]`
(enabled, input_path, output_path, post_hook). Sources:

| Template | Edit this | Writes | Applies when |
|---|---|---|---|
| gnoct-gtk | `templates/gnoct-gtk/_color-palette-gnoct.scss` | `~/.local/share/gnoct-gtk/src/sass/_color-palette-gnoct.scss`, then `build.sh` builds `~/.themes/gNoct-GTK` (selects nothing) | reopen GTK apps (if gNoct-GTK is chosen in nwg-look) |
| gnoct-libadwaita | `templates/gnoct-libadwaita/gnoct-libadwaita.css` | `~/.config/gtk-4.0/gnoct-libadwaita.css` (colours only, stock Adwaita layout) | reopen GNOME apps (if `gtk-4.0/gtk.css` imports it) |
| gnoct-kvantum-config / -svg | `templates/gnoct-kvantum/*.tmpl` | `~/.config/Kvantum/gNoct-Kvantum/` | reopen Qt apps |
| gnoct-kitty (disabled; kitty uses Noctalia's built-in kitty template) | `templates/gnoct-kitty/gnoct.conf` | `~/.config/kitty/themes/gnoct.conf` (included from kitty.conf) | live (SIGUSR1) |
| gnoct-zen (disabled; Zen is themed by hand) | `templates/gnoct-zen/gnoct-colors.css` | Zen profile `chrome/gnoct-colors.css` | restart Zen |
| gnoct-vscodium | `templates/gnoct-vscodium/gnoct-color-theme.json` (regenerate with `make-template.py`) | extension `gravityboots.gnoct-theme` | reload window |
| gnoct-obsidian | `templates/gnoct-obsidian/gnoct.css` | vault `.obsidian/snippets/gnoct.css` | instant |

Built-in Noctalia templates used: Luciole (and kitty if you enable it). Keep the built-in GTK 3, GTK 4, Qt and
KColorScheme templates OFF: they write to the same apps and would undo gNoct-GTK / gNoct-Kvantum.

GTK suggested-action buttons (dialog OK/Select + hover glow) use secondary: `$gnoct-suggested` in the palette template.

## 2b. What is automatic vs your choice
The templates only write files. Nothing switches an app to gNoct by itself; each app uses gNoct
because of one setting you control:
- GTK3 + plain GTK4 apps: theme `gNoct-GTK` in nwg-look (Widgets tab).
- GNOME/libadwaita apps: the line `@import url("gnoct-libadwaita.css");` in `~/.config/gtk-4.0/gtk.css`.
- Qt: style kvantum in qt5ct/qt6ct + theme `gNoct-Kvantum` in Kvantum Manager.
- kitty: Noctalia's built-in kitty template (enable it in Settings > Templates).  Zen: manual.
- VSCodium: colour theme "gNoct".  Obsidian: the "gnoct" CSS snippet toggle.
- Turn a template off entirely: `enabled = false` in its config.toml block.
The files follow whatever palette Noctalia is using (they are named gNoct, not tied to one palette).

## 3. Common tweaks
- Transparency, GTK: off (`$gnoct-alpha` / `$gnoct-layer-alpha` = 1 at the top of `templates/gnoct-gtk/_color-palette-gnoct.scss`).
- Transparency, Qt: `reduce_window_opacity` / `reduce_menu_opacity` (percent) in `gnoct-kvantum/gNoct-Kvantum.kvconfig.tmpl`.
- GTK widget shapes/sizes: Tokyonight SCSS in `~/.local/share/gnoct-gtk/src/sass/gtk/` (local edits are marked `gNoct`).
- Fonts: GTK = nwg-look (Adwaita Sans 10); Qt = qt5ct/qt6ct Fonts tab (IoskeleyMono 10).

## 4. Template syntax
`{{ colors.<token>.<dark|light|default>.<hex|rgba|hex_stripped> }}`, with filters:
`| lighten 5`, `| darken 5`, `| set_alpha 0.5` (use with .rgba), `| saturate 10`, `| rotate_hue 20`.
Test a template without touching anything:
`noctalia theme --theme-json "~/.config/noctalia/palettes/gNoct Midnight.json" -r in.tmpl:/tmp/out`

## 5. Rebuild / debug
- GTK by hand: `bash ~/.config/noctalia/templates/gnoct-gtk/build.sh dark` (log: `~/.cache/gnoct-gtk-build.log`)
- Noctalia template errors: `~/.cache/noctalia/noctalia.log` (search `template`)
- Backups from before gNoct: `~/systemconfigs/theme-backups/2026-12-04-pre-gnoct/`

## 6. Dotfiles (yadm)
Commit these:
- `~/.config/noctalia/config.toml` (the `[theme.templates.user.gnoct-*]` blocks)
- `~/.config/noctalia/palettes/gNoct Midnight.json`
- `~/.config/noctalia/templates/` (this guide + all `gnoct-*` folders)
- `~/.local/share/gnoct-gtk/` (patched Tokyonight SCSS source + licence; needed to rebuild gNoct-GTK)
- `~/.config/gtk-3.0/settings.ini`, `~/.config/gtk-4.0/settings.ini` (`gtk-theme-name=gNoct-GTK`)
- `~/.config/gtk-3.0/gtk.css` (old overrides commented out)
- `~/.config/gtk-4.0/gtk.css`, `~/.config/gtk-4.0/gtk-dark.css` (the `gnoct-libadwaita.css` import)
- `~/.config/Kvantum/kvantum.kvconfig` (selects gNoct-Kvantum)

Optional (generated; Noctalia rebuilds them on the next theme apply, committing them only means a fresh
install looks right before that):
- `~/.config/gtk-4.0/gnoct-libadwaita.css`
- `~/.config/Kvantum/gNoct-Kvantum/`
- `~/.themes/gNoct-GTK/`
- `~/.vscode-oss/extensions/gravityboots.gnoct-theme/`

Don't commit:
- `~/systemconfigs/theme-backups/` (~350 MB; add it to `~/.config/yadm/gitignore_global`)
- Leftovers, safe to delete: `~/.config/gtk-4.0/{assets.gnoct-old-link,gtk.css.mvprobe,gtk.css.pre-gnoct}`,
  `~/.config/kitty/themes/gnoct.conf`, Zen `chrome/gnoct-colors.css`, empty `~/builds/Tokyonight-GTK-Theme`

Packages needed on a fresh install (not yet in `systemconfigs/pkglist-pacman.txt`): `sassc`, `librsvg`.
