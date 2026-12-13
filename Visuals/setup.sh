#!/usr/bin/env bash
# تجهيز بيئة الصور (شيل الخلفية). ComfyUI و InvokeAI ليهم تسطيب لوحدهم.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -d .venv ]; then
  python3 -m venv .venv
fi
# shellcheck disable=SC1091
. .venv/bin/activate

pip install --upgrade pip
echo "== تنزيل rembg و Pillow =="
pip install "rembg[cpu]" pillow

mkdir -p out
echo
echo "تم. فعل البيئة:  source .venv/bin/activate"
echo "بعد كده: python remove-bg.py input.png output.png"
echo
echo "ملحوظة: ComfyUI و InvokeAI بيتسطّبوا لوحدهم من صفحاتهم:"
echo "  https://github.com/Comfy-Org/ComfyUI"
echo "  https://github.com/invoke-ai/InvokeAI"
