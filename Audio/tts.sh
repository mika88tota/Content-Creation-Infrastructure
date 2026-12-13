#!/usr/bin/env bash
# تحويل ملف نصي لصوت باستخدام Piper.
# الاستخدام: PIPER_VOICE=/path/to/voice.onnx ./tts.sh script.txt out/voice.wav
set -euo pipefail
cd "$(dirname "$0")"

IN="${1:-}"
OUT="${2:-out/voice.wav}"

if [ -z "$IN" ]; then
  echo "الاستخدام: PIPER_VOICE=/path/to/voice.onnx ./tts.sh script.txt [out/voice.wav]"
  exit 1
fi
if [ ! -f "$IN" ]; then
  echo "ملف النص مش موجود: $IN"
  exit 1
fi
if [ -z "${PIPER_VOICE:-}" ]; then
  echo "حدد موديل الصوت الأول، مثال:"
  echo "  PIPER_VOICE=/path/to/ar_JO-kareem-medium.onnx ./tts.sh $IN $OUT"
  echo "الأصوات من: https://huggingface.co/rhasspy/piper-voices"
  exit 1
fi
if ! command -v piper >/dev/null 2>&1; then
  echo "piper مش متسطّب. شغّل ./setup.sh الأول، وبعدين: source .venv/bin/activate"
  exit 1
fi

mkdir -p "$(dirname "$OUT")"
piper --model "$PIPER_VOICE" --output_file "$OUT" < "$IN"
echo "تم: $OUT"
