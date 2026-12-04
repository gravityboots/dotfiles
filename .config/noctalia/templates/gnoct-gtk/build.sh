#!/usr/bin/env bash
# gNoct-GTK builder -- run by Noctalia's "gnoct-gtk" user template after it renders the palette.
# Usage: build.sh [dark|light]
# Compiles the Tokyonight-based SCSS with the current Noctalia palette into ~/.themes/gNoct-GTK.
# It does not select the theme or touch ~/.config/gtk-4.0.
set -euo pipefail

MODE="${1:-dark}"
NAME="gNoct-GTK"
SRC="${XDG_DATA_HOME:-$HOME/.local/share}/gnoct-gtk/src"
THEME="$HOME/.themes/$NAME"
LOG="${XDG_CACHE_HOME:-$HOME/.cache}/gnoct-gtk-build.log"
exec >"$LOG" 2>&1
echo "gnoct-gtk build $(date '+%F %T') mode=$MODE"

fail() { echo "ERROR: $*"; command -v notify-send >/dev/null && notify-send -a gNoct "gNoct-GTK build failed" "$*"; exit 1; }
command -v sassc >/dev/null || fail "sassc is not installed (sudo pacman -S sassc)"
[ -f "$SRC/sass/_color-palette-gnoct.scss" ] || fail "palette not rendered: $SRC/sass/_color-palette-gnoct.scss"

[ "$MODE" = light ] && VARIANT=Light || VARIANT=Dark
cp -f "$SRC/sass/_tweaks.scss" "$SRC/sass/_tweaks-temp.scss"

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
for v in gtk-3.0 gtk-4.0; do
    mkdir -p "$TMP/$v"
    sassc -t expanded "$SRC/main/$v/gtk-$VARIANT.scss" "$TMP/$v/gtk.css" || fail "sassc $v gtk-$VARIANT"
    sassc -t expanded "$SRC/main/$v/gtk-Dark.scss"     "$TMP/$v/gtk-dark.css" || fail "sassc $v gtk-Dark"
done

# PNG assets (selection checkboxes, scale marks): re-render only when the accent changes
ACCENT="$(grep -m1 -oE '^\$g[dl]-accent: *#[0-9a-fA-F]{6}' "$SRC/sass/_color-palette-gnoct.scss" | grep -oE '#[0-9a-fA-F]{6}' || true)"
[ "$VARIANT" = Light ] && ACCENT="$(grep -m1 -oE '^\$gl-accent: *#[0-9a-fA-F]{6}' "$SRC/sass/_color-palette-gnoct.scss" | grep -oE '#[0-9a-fA-F]{6}')"
ASSETS="$SRC/assets/gtk/rendered"
if [ -n "$ACCENT" ] && [ "$(cat "$ASSETS/.accent" 2>/dev/null)" != "$ACCENT" ] && command -v rsvg-convert >/dev/null; then
    mkdir -p "$ASSETS"
    sed -e "s/#27a1b9/$ACCENT/gI" -e "s/#006a83/$ACCENT/gI" "$SRC/assets/gtk/assets.svg" > "$TMP/assets.svg"
    while read -r id; do
        [ -n "$id" ] || continue
        rsvg-convert -i "$id" -o "$ASSETS/$id.png"   "$TMP/assets.svg" || true
        rsvg-convert -i "$id" -z 2 -o "$ASSETS/$id@2.png" "$TMP/assets.svg" || true
    done < "$SRC/assets/gtk/assets.txt"
    echo "$ACCENT" > "$ASSETS/.accent"
    echo "rendered assets for $ACCENT"
fi
[ -d "$ASSETS" ] || ASSETS="$SRC/assets/gtk/assets"   # fallback: upstream pre-rendered set

# Assemble into a fresh dir, then swap it in
NEW="$TMP/$NAME"
mkdir -p "$NEW/gtk-3.0/assets" "$NEW/gtk-4.0/assets"
cp "$TMP/gtk-3.0/"*.css "$NEW/gtk-3.0/"; cp "$TMP/gtk-4.0/"*.css "$NEW/gtk-4.0/"
cp -r "$ASSETS/." "$NEW/gtk-3.0/assets/"; rm -f "$NEW/gtk-3.0/assets/.accent"
# the CSS references assets/scalable/*.svg (check/radio marks), so keep that subfolder
cp -r "$SRC/assets/gtk/scalable" "$NEW/gtk-3.0/assets/"
cp -r "$SRC/assets/gtk/scalable" "$NEW/gtk-4.0/assets/"
cat > "$NEW/index.theme" <<EOT
[Desktop Entry]
Type=X-GNOME-Metatheme
Name=$NAME
Comment=gNoct: Tokyonight-GTK widgets with Noctalia colours (gravityboots)
Encoding=UTF-8

[X-GNOME-Metatheme]
GtkTheme=$NAME
EOT
mkdir -p "$HOME/.themes"
if [ -d "$THEME" ]; then
    # replace contents in place so the theme directory itself never disappears
    for d in gtk-3.0 gtk-4.0; do
        mkdir -p "$THEME/$d"
        cp -r "$NEW/$d/." "$THEME/$d/"
    done
    cp "$NEW/index.theme" "$THEME/index.theme"
else
    cp -r "$NEW" "$THEME"
fi

# Nothing is selected or linked here on purpose: choose gNoct-GTK yourself (nwg-look).
# libadwaita/GNOME apps get colours from the separate "gnoct-libadwaita" template instead.
echo "done"
