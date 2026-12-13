#!/usr/bin/env bash
# تنضيف الصوت: قطع الترددات الواطية + تقليل النويز + ظبط المستوى على -16 LUFS.
# الاستخدام: ./clean-audio.sh in.wav out.wav
set -euo pipefail
cd "$(dirname "$0")"

IN="${1:-}"
OUT="${2:-out/voice-clean.wav}"
if [ -z "$IN" ] || [ ! -f "$IN" ]; then
  echo "الاستخدام: ./clean-audio.sh in.wav [out/voice-clean.wav]"
  exit 1
fi
if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "FFmpeg مش موجود. نزّله من https://ffmpeg.org/download.html"
  exit 1
fi

mkdir -p "$(dirname "$OUT")"
ffmpeg -hide_banner -y -i "$IN" \
  -af "highpass=f=80,afftdn=nf=-25,loudnorm=I=-16:TP=-1.5:LRA=11" \
  -ar 48000 -ac 1 "$OUT"
echo "تم: $OUT (مستوى -16 LUFS، مونو 48kHz)"
