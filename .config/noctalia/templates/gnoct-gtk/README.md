# gNoct-GTK (gravityboots)

Custom GTK theme: Tokyonight-GTK-Theme widgets (Fausto-Korpsvart, GPL-3.0) recoloured from the active Noctalia palette.

- `_color-palette-gnoct.scss` - Noctalia user template ("gnoct-gtk" in config.toml). Rendered to
  `~/.local/share/gnoct-gtk/src/sass/_color-palette-gnoct.scss` on every theme change.
  `$gnoct-alpha` / `$gnoct-layer-alpha` are 1 (opaque); raise transparency there if ever wanted.
- `build.sh [dark|light]` - post hook. Compiles with sassc into `~/.themes/gNoct-GTK`. It does not select
  the theme (use nwg-look) and does not touch ~/.config/gtk-4.0 (GNOME apps use the gnoct-libadwaita template).
  Log: `~/.cache/gnoct-gtk-build.log`
- SCSS source (patched `_colors.scss` lines are marked `// gNoct`): `~/.local/share/gnoct-gtk/src`
- Requires: sassc, rsvg-convert (librsvg)

Manual rebuild: `bash ~/.config/noctalia/templates/gnoct-gtk/build.sh dark`

## Local patches to the Tokyonight source (search for `gNoct`)
- `sass/_colors.scss`: translucent `$background/$titlebar/$popover/$menu` (`$gnoct-alpha`) and
  `$surface/$base/$base-alt/$card` (`$gnoct-layer-alpha`); `$gnoct-mark-base` so check/radio marks
  stay light like stock Tokyonight even on a bright accent.
- `sass/gtk/_common-3.0.scss`, `_common-4.0.scss`: check/radio use `on($gnoct-mark-base…)`;
  scale slider knob centre is `opacify(…, 1)` (solid, like stock).
