#!/usr/bin/env bash
# تجميع فيديو من صور + ملف صوت (تعليق صوتي).
# الاستخدام: ./make-video.sh images.txt voice.wav out/video.mp4
# ملف الصور: كل سطر فيه مسار الصورة ومدتها بالثواني، مثال:
#   images/01.png 6
#   images/02.png 8
set -euo pipefail
cd "$(dirname "$0")"

LIST="${1:-}"
AUDIO="${2:-}"
OUT="${3:-out/video.mp4}"
W="${W:-1920}"
H="${H:-1080}"
FPS="${FPS:-30}"

if [ -z "$LIST" ] || [ -z "$AUDIO" ]; then
  echo "الاستخدام: ./make-video.sh images.txt voice.wav [out/video.mp4]"
  exit 1
fi
if [ ! -f "$LIST" ]; then echo "ملف الصور مش موجود: $LIST"; exit 1; fi
if [ ! -f "$AUDIO" ]; then echo "ملف الصوت مش موجود: $AUDIO"; exit 1; fi
if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "FFmpeg مش موجود. نزّله من https://ffmpeg.org/download.html"; exit 1
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
CONCAT="$TMP/list.txt"
: > "$CONCAT"

BASE="$(pwd)"
LAST=""
while read -r IMG DUR _; do
  [ -z "${IMG:-}" ] && continue
  case "$IMG" in \#*) continue ;; esac
  # المسار النسبي يتحول لمطلق عشان concat يلاقيه
  case "$IMG" in /*) FULL="$IMG" ;; *) FULL="$BASE/$IMG" ;; esac
  if [ ! -f "$FULL" ]; then echo "الصورة مش موجودة: $IMG"; exit 1; fi
  printf "file '%s'\nduration %s\n" "$FULL" "${DUR:-5}" >> "$CONCAT"
  LAST="$FULL"
done < "$LIST"

if [ -z "$LAST" ]; then echo "ملف الصور فاضي: $LIST"; exit 1; fi
# FFmpeg محتاج آخر صورة متكررة عشان يحترم مدتها
printf "file '%s'\n" "$LAST" >> "$CONCAT"

mkdir -p "$(dirname "$OUT")"
echo "== بيعمل الفيديو =="
ffmpeg -hide_banner -y \
  -f concat -safe 0 -i "$CONCAT" \
  -i "$AUDIO" \
  -vf "scale=${W}:${H}:force_original_aspect_ratio=decrease,pad=${W}:${H}:(ow-iw)/2:(oh-ih)/2,setsar=1,format=yuv420p" \
  -r "$FPS" -c:v libx264 -preset veryfast -crf 23 \
  -c:a aac -b:a 192k -shortest "$OUT"

echo "تم: $OUT"
ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$OUT" | xargs -I{} echo "المدة: {} ثانية"
