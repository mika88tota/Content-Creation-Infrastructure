#!/usr/bin/env bash
# تجهيز بيئة الصوت. شغّله مرة واحدة.
set -euo pipefail
cd "$(dirname "$0")"

echo "== فحص FFmpeg =="
if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "FFmpeg مش موجود. نزّله من https://ffmpeg.org/download.html الأول."
  exit 1
fi
ffmpeg -version | head -1

if [ ! -d .venv ]; then
  python3 -m venv .venv
fi
# shellcheck disable=SC1091
. .venv/bin/activate

pip install --upgrade pip
echo "== تنزيل faster-whisper و piper =="
pip install faster-whisper piper-tts

mkdir -p out
echo
echo "تم. فعل البيئة:  source .venv/bin/activate"
echo "بعد كده: PIPER_VOICE=/path/to/voice.onnx ./tts.sh script.txt out/voice.wav"
