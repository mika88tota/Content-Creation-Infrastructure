#!/usr/bin/env bash
# حرق ملف ترجمة .srt على الفيديو (الترجمة بتبقى جزء من الصورة).
# الاستخدام: ./burn-subs.sh video.mp4 subs.srt out/video-subtitled.mp4
set -euo pipefail
cd "$(dirname "$0")"

VIDEO="${1:-}"
SRT="${2:-}"
OUT="${3:-out/video-subtitled.mp4}"
STYLE="${STYLE:-FontName=Arial,FontSize=24,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginV=45}"

if [ -z "$VIDEO" ] || [ -z "$SRT" ]; then
  echo "الاستخدام: ./burn-subs.sh video.mp4 subs.srt [out/video-subtitled.mp4]"
  exit 1
fi
if [ ! -f "$VIDEO" ]; then echo "الفيديو مش موجود: $VIDEO"; exit 1; fi
if [ ! -f "$SRT" ]; then echo "ملف الترجمة مش موجود: $SRT"; exit 1; fi
if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "FFmpeg مش موجود. نزّله من https://ffmpeg.org/download.html"; exit 1
fi

mkdir -p "$(dirname "$OUT")"
echo "== بيحرق الترجمة =="
ffmpeg -hide_banner -y -i "$VIDEO" \
  -vf "subtitles=${SRT}:force_style='${STYLE}'" \
  -c:v libx264 -preset veryfast -crf 23 -c:a copy "$OUT"
echo "تم: $OUT"
