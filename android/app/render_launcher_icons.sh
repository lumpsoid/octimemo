#!/usr/bin/env bash
# Renders the launcher icon of every source set that has a launcher_icon/
# folder (main = production, development, staging). Each holds the
# adaptive-icon layers on the 108x108dp canvas: foreground.svg (ink and seal,
# transparent), background.svg (paper) and monochrome.svg (the foreground
# with the seal's glyph cut out, since a themed icon reads only alpha: a
# painted glyph would vanish into a solid square). They become the source set's
# res/mipmap-*/ bitmaps and its ic_launcher-playstore.png. The adaptive-icon
# XML lives only in main and names the same mipmaps, so a flavour overrides
# the icon by shipping just these bitmaps.
#
# Needs chromium, which renders the SVG filters (paper grain, ink wobble, seal
# speckle) exactly as the design was approved, and ImageMagick.
set -euo pipefail

app=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
big=1296 # 108dp at 12px/dp, downscaled from here to every density

render() { # <source set dir>
  local set=$1 src=$1/launcher_icon layer density name scale dir size legacy
  for layer in foreground background monochrome; do
    printf '<html><body style="margin:0"><img src="file://%s/%s.svg" style="display:block;width:100vw;height:100vh"></body></html>' \
      "$src" "$layer" >"$tmp/$layer.html"
    chromium --headless --disable-gpu --no-sandbox --hide-scrollbars \
      --default-background-color=00000000 --window-size="$big,$big" \
      --screenshot="$tmp/$layer.png" "file://$tmp/$layer.html" >/dev/null 2>&1
  done

  # The legacy and store icons are the full composite, cut to what launchers
  # show of an adaptive icon: its inner 72dp.
  magick "$tmp/background.png" "$tmp/foreground.png" -composite \
    -gravity center -crop $((big * 2 / 3))x$((big * 2 / 3))+0+0 +repage "$tmp/shown.png"
  # no timestamp chunks, so an unchanged icon re-renders byte for byte
  magick "$tmp/shown.png" -resize 512x512 -strip -define png:exclude-chunks=date,time "$set/ic_launcher-playstore.png"

  for density in mdpi:1 hdpi:1.5 xhdpi:2 xxhdpi:3 xxxhdpi:4; do
    name=${density%%:*} scale=${density##*:}
    dir="$set/res/mipmap-$name"
    size=$(awk "BEGIN { print 108 * $scale }")
    legacy=$(awk "BEGIN { print 48 * $scale }")
    mkdir -p "$dir"
    magick "$tmp/foreground.png" -resize "${size}x$size" -define webp:lossless=true "$dir/ic_launcher_foreground.webp"
    magick "$tmp/background.png" -resize "${size}x$size" -quality 90 "$dir/ic_launcher_background.webp"
    magick "$tmp/monochrome.png" -resize "${size}x$size" -define webp:lossless=true "$dir/ic_launcher_monochrome.webp"
    # Pre-Oreo launchers take the bitmap as is: a rounded square and a circle.
    legacy_icon "$legacy" "roundrectangle 0,0 $((legacy - 1)),$((legacy - 1)) $((legacy * 18 / 100)),$((legacy * 18 / 100))" "$dir/ic_launcher.webp"
    legacy_icon "$legacy" "circle $((legacy / 2)),$((legacy / 2)) $((legacy / 2)),0" "$dir/ic_launcher_round.webp"
  done
}

legacy_icon() { # <size> <mask shape> <out>
  magick "$tmp/shown.png" -resize "${1}x$1" \
    \( +clone -alpha extract -fill black -colorize 100 -fill white -draw "$2" \) \
    -alpha off -compose CopyOpacity -composite -define webp:lossless=true "$3"
}

for src in "$app"/src/*/launcher_icon; do
  echo "rendering $(basename "$(dirname "$src")")"
  render "$(dirname "$src")"
done
