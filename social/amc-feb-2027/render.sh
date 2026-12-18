#!/bin/bash
# Renders each share image at 2x then downsizes. Usage: ./render.sh
SP="$(cd "$(dirname "$0")" && pwd)"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for spec in og-1200x630 post-1080x1350 story-1080x1920; do
  wh="${spec##*-}"; w="${wh%x*}"; h="${wh#*x}"
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --no-sandbox --allow-file-access-from-files \
    --force-device-scale-factor=2 --window-size=$w,$h --virtual-time-budget=4000 \
    --screenshot="$SP/$spec@2x.png" "file://$SP/$spec.html" >/dev/null 2>&1
  sips -z $h $w "$SP/$spec@2x.png" --out "$SP/$spec.png" >/dev/null && rm "$SP/$spec@2x.png"
  echo "$spec.png $(sips -g pixelWidth -g pixelHeight "$SP/$spec.png" | tail -2 | awk '{print $2}' | tr '\n' ' ')"
done
