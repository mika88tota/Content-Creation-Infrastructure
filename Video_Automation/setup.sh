#!/usr/bin/env bash
# تجهيز بيئة الفيديو. شغّله مرة واحدة.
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
echo "== تنزيل المكتبات =="
pip install moviepy argostranslate

mkdir -p out images
echo
echo "تم. فعل البيئة:  source .venv/bin/activate"
