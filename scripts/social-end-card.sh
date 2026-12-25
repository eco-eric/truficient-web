#!/usr/bin/env bash
# Truficient social video standard. Run from any directory with Bash and FFmpeg
# (drawtext + libx264). Pass an Inter Bold TTF via INTER_BOLD if needed.
# Usage: bash scripts/social-end-card.sh vertical estimate output.mp4
# Use the final four seconds of the music bed underneath this silent master.
# Keep manufacturer names and product claims in the preceding footage.
# For single-zone mini splits use https://truficient.com/mini-split-estimate#estimate-form
# in the post. Confirm the campaign phone and license against the website before release.
set -euo pipefail
cd_root="$(cd "$(dirname "$0")/.." && pwd)"
logo="$cd_root/src/assets/truficient-logo.webp"
format=${1:-vertical}
campaign=${2:-estimate}
out=${3:-Truficient-$format-$campaign.mp4}
case "$format" in
  vertical) w=1080; h=1920; split=816; logoWidth=900; center=594; y=946 ;;
  square) w=1080; h=1080; split=440; logoWidth=850; center=225; y=535 ;;
  wide) w=1920; h=1080; split=440; logoWidth=930; center=225; y=535 ;;
  *) echo "Choose vertical, square or wide" >&2; exit 2 ;;
esac
case "$campaign" in
  estimate) cta="Schedule an Estimate"; destination="214-238-4349" ;;
  service) cta="Schedule Service"; destination="214-238-4349" ;;
  education) cta="Explore Your Options"; destination="Truficient.com" ;;
  *) echo "Choose estimate, service or education" >&2; exit 2 ;;
esac
font=${INTER_BOLD:-}
if [[ -z "$font" ]]; then
  font=$(fc-match -f '%{file}' 'Inter:style=Bold')
  [[ $(fc-match -f '%{family}' 'Inter:style=Bold') == Inter* ]] || {
    echo "Install Inter Bold or set INTER_BOLD to its font file" >&2; exit 1; }
fi
[[ -r "$font" && -r "$logo" ]] || { echo "Missing font or logo" >&2; exit 1; }
# Website palette from src/index.css. Use the original logo on white.
# One action per card. Hold every line in place, including on muted playback.
ffmpeg -hide_banner -loglevel error -n -f lavfi -i "color=white:s=${w}x${h}:r=30:d=4" -i "$logo" \
  -filter_complex "
  [1:v]crop=870:250:20:106,scale=$logoWidth:-2:flags=lanczos[mark];
  [0:v][mark]overlay=(W-w)/2:$center-h/2,
  drawbox=x=0:y=$split:w=iw:h=ih:color=0x435363:t=fill,
  drawbox=x=0:y=$split:w='iw*1':h=8:color=0xFFB547:t=fill,
  drawtext=fontfile='$font':text='$cta':fontsize=59:fontcolor=white:x=(w-tw)/2:y=$y,
  drawtext=fontfile='$font':text='$destination':fontsize=99:fontcolor=0xFFB547:x=(w-tw)/2:y=$((y+107)),
  drawtext=fontfile='$font':text='Dallas–Fort Worth    /    TACLB77247C':fontsize=32:fontcolor=white:x=(w-tw)/2:y=$((y+300)),
  format=yuv420p[v]" -map '[v]' -an -frames:v 120 -c:v libx264 -preset veryfast -crf 16 -movflags +faststart "$out"
