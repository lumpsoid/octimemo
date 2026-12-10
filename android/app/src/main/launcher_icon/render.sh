#!/usr/bin/env bash
# Renders the production launcher icon from its two adaptive-icon layers,
# foreground.svg (ink and seal, transparent) and background.svg (paper), both
# on the 108x108dp adaptive canvas, into ../res/mipmap-*/ and
# ../ic_launcher-playstore.png.
#
# Needs chromium, which renders the SVG filters (paper grain, ink wobble, seal
# speckle) exactly as the design was approved, and ImageMagick.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
res="$here/../res"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

big=1296 # 108dp at 12px/dp, downscaled from here to every density
for layer in foreground background; do
  printf '<html><body style="margin:0"><img src="file://%s/%s.svg" style="display:block;width:100vw;height:100vh"></body></html>' \
    "$here" "$layer" >"$tmp/$layer.html"
  chromium --headless --disable-gpu --no-sandbox --hide-scrollbars \
    --default-background-color=00000000 --window-size="$big,$big" \
    --screenshot="$tmp/$layer.png" "file://$tmp/$layer.html" >/dev/null 2>&1
done

# The legacy and store icons are the full composite, cut to what launchers
# show of an adaptive icon: its inner 72dp.
magick "$tmp/background.png" "$tmp/foreground.png" -composite \
  -gravity center -crop $((big * 2 / 3))x$((big * 2 / 3))+0+0 +repage "$tmp/shown.png"
magick "$tmp/shown.png" -resize 512x512 "$here/../ic_launcher-playstore.png"

lossless=(-define webp:lossless=true)
for density in mdpi:1 hdpi:1.5 xhdpi:2 xxhdpi:3 xxxhdpi:4; do
  name=${density%%:*} scale=${density##*:}
  dir="$res/mipmap-$name"
  layer=$(awk "BEGIN { print 108 * $scale }")
  legacy=$(awk "BEGIN { print 48 * $scale }")
  mkdir -p "$dir"
  magick "$tmp/foreground.png" -resize "${layer}x$layer" "${lossless[@]}" "$dir/ic_launcher_foreground.webp"
  magick "$tmp/background.png" -resize "${layer}x$layer" -quality 90 "$dir/ic_launcher_background.webp"
  # Pre-Oreo launchers take the bitmap as is: a rounded square and a circle.
  magick "$tmp/shown.png" -resize "${legacy}x$legacy" \
    \( +clone -alpha extract -fill black -colorize 100 -fill white \
       -draw "roundrectangle 0,0 $((legacy - 1)),$((legacy - 1)) $((legacy * 18 / 100)),$((legacy * 18 / 100))" \) \
    -alpha off -compose CopyOpacity -composite "${lossless[@]}" "$dir/ic_launcher.webp"
  magick "$tmp/shown.png" -resize "${legacy}x$legacy" \
    \( +clone -alpha extract -fill black -colorize 100 -fill white \
       -draw "circle $((legacy / 2)),$((legacy / 2)) $((legacy / 2)),0" \) \
    -alpha off -compose CopyOpacity -composite "${lossless[@]}" "$dir/ic_launcher_round.webp"
done
