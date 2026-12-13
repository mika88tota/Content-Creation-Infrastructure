#!/usr/bin/env bash
# تجهيز بيئة العمل لقسم Scripts. شغّله مرة واحدة بس.
set -euo pipefail
cd "$(dirname "$0")"

echo "== فحص بايثون =="
python3 --version

if [ ! -d .venv ]; then
  echo "== عمل بيئة معزولة =="
  python3 -m venv .venv
fi

# shellcheck disable=SC1091
. .venv/bin/activate

echo "== تحديث pip =="
pip install --upgrade pip

echo "== تنزيل المكتبات =="
# markitdown: تحويل الملفات لنص. خفيفة.
pip install markitdown

# crawl4ai: سحب نص الصفحات. تقيلة شوية (بتنزّل متصفح).
read -r -p "تنزّل crawl4ai كمان؟ (y/n) " ans
if [ "${ans:-n}" = "y" ]; then
  pip install crawl4ai
  python -m playwright install chromium || echo "لو فشل تنزيل المتصفح، شغّل: python -m playwright install chromium"
fi

echo
echo "== فحص Ollama =="
if command -v ollama >/dev/null 2>&1; then
  echo "Ollama موجود. الموديلات المتاحة:"
  ollama list || true
else
  echo "Ollama مش متسطّب. نزّله من: https://ollama.com/download"
fi

mkdir -p out
echo
echo "تم. فعل البيئة بأمر:  source .venv/bin/activate"
