#!/usr/bin/env bash
# Renders the app's icons from the SVGs next to this script, which derive from
# QuantumDAG's cmd/qdagexplorer/site/public/icon.svg.
# Needs ffmpeg and Chrome (CHROME=/path/to/chrome when it isn't on PATH).
set -euo pipefail
here=$(cd "$(dirname "$0")" && { pwd -W 2>/dev/null || pwd; })
cd "$here/../.."
chrome=${CHROME:-chrome}
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
workdir=$(cd "$work" && { pwd -W 2>/dev/null || pwd; })

for name in logo square round foreground; do
  echo "<style>*{margin:0}svg{display:block;width:1024px;height:1024px}</style>$(cat "$here/$name.svg")" > "$work/$name.html"
  "$chrome" --headless=new --disable-gpu --user-data-dir="$workdir/profile" \
    --default-background-color=00000000 --window-size=1024,1024 --hide-scrollbars \
    --screenshot="$workdir/$name.png" "file:///$workdir/$name.html" 2>/dev/null
done

out() { ffmpeg -v error -y -i "$workdir/$1.png" -vf "scale=$2:$2:flags=lanczos,format=${4:-rgba}" "$3"; }

out logo 1024 assets/qdag.png
out logo 180 assets/qdag_transparent_180.png
out logo 128 assets/qdag_icon.png
out logo 120 assets/qr_code_icon.png

res=android/app/src/main/res
for d in mdpi:48:108 hdpi:72:162 xhdpi:96:216 xxhdpi:144:324 xxxhdpi:192:432; do
  IFS=: read -r density icon foreground <<< "$d"
  out logo "$icon" "$res/mipmap-$density/ic_launcher.png"
  out round "$icon" "$res/mipmap-$density/ic_launcher_round.png"
  out foreground "$foreground" "$res/mipmap-$density/ic_launcher_foreground.png"
done

# The App Store rejects icons with an alpha channel.
ios=ios/Runner/Assets.xcassets/AppIcon.appiconset
for i in 20:1:20 20:2:40 20:3:60 29:1:29 29:2:58 29:3:87 40:1:40 40:2:80 40:3:120 60:2:120 60:3:180 76:1:76 76:2:152 83.5:2:167; do
  IFS=: read -r points scale pixels <<< "$i"
  out square "$pixels" "$ios/Icon-App-${points}x${points}@${scale}x.png" rgb24
done
out square 1024 "$ios/ItunesArtwork@2x.png" rgb24

for size in 16 32 64 128 256 512 1024; do
  out logo "$size" "macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_$size.png"
done

ffmpeg -v error -y -i "$workdir/logo.png" -filter_complex \
  "[0]format=rgba,split=4[a][b][c][d];[a]scale=16:16:flags=lanczos[a1];[b]scale=32:32:flags=lanczos[b1];[c]scale=48:48:flags=lanczos[c1];[d]scale=256:256:flags=lanczos[d1]" \
  -map "[a1]" -map "[b1]" -map "[c1]" -map "[d1]" -c:v png windows/runner/resources/app_icon.ico

out logo 256 linux/quantumdag_mobile.png

out logo 32 web/favicon.png
for size in 192 512; do
  out logo "$size" "web/icons/Icon-$size.png"
  out square "$size" "web/icons/Icon-maskable-$size.png"
done
out logo 1024 web/qdag.png
