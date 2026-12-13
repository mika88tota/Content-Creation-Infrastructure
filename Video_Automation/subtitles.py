#!/usr/bin/env python3
"""ترجمة نصية (SRT) من الصوت، مع اختيار ترجمة اللغة.

الاستخدام:
    python subtitles.py voice.wav out/subs.srt --lang ar --model small
    python subtitles.py voice.wav out/subs-en.srt --lang ar --translate-to en
"""
import argparse
import sys
from pathlib import Path


def format_time(seconds: float) -> str:
    if seconds < 0:
        seconds = 0
    ms = int(round(seconds * 1000))
    h, ms = divmod(ms, 3_600_000)
    m, ms = divmod(ms, 60_000)
    s, ms = divmod(ms, 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"


def translate_lines(lines, from_code: str, to_code: str):
    try:
        from argostranslate import translate
    except ImportError:
        print("محتاج argostranslate: pip install argostranslate", file=sys.stderr)
        return None
    src = translate.get_language(from_code)
    dst = translate.get_language(to_code)
    if src is None or dst is None:
        print("اللغة مش متسطّبة في Argos. نزّل حزمة اللغة الأول.", file=sys.stderr)
        return None
    return [translate.translate(text, src, dst) for text in lines]


def main() -> int:
    p = argparse.ArgumentParser(description="صوت إلى ترجمة SRT")
    p.add_argument("input")
    p.add_argument("output")
    p.add_argument("--lang", default=None, help="لغة الصوت، مثال: ar")
    p.add_argument("--model", default="small", help="tiny / base / small / medium / large-v3")
    p.add_argument("--device", default="cpu", help="cpu أو cuda")
    p.add_argument("--translate-to", default=None, help="كود اللغة المطلوبة للترجمة، مثال: en")
    args = p.parse_args()

    src = Path(args.input)
    if not src.exists():
        print(f"الملف مش موجود: {src}", file=sys.stderr)
        return 1
    try:
        from faster_whisper import WhisperModel
    except ImportError:
        print("محتاج faster-whisper: ./setup.sh && source .venv/bin/activate", file=sys.stderr)
        return 1

    print(f"بيحمّل الموديل: {args.model} ...")
    model = WhisperModel(args.model, device=args.device, compute_type="int8")
    segments, info = model.transcribe(str(src), language=args.lang, vad_filter=True)
    rows = [(s.start, s.end, s.text.strip()) for s in segments if s.text.strip()]
    if not rows:
        print("مفيش كلام اتلقى في الملف.", file=sys.stderr)
        return 1

    if args.translate_to:
        print(f"بيترجم من {info.language} لـ {args.translate_to} ...")
        translated = translate_lines([r[2] for r in rows], info.language, args.translate_to)
        if translated is None:
            return 1
        rows = [(s, e, t) for (s, e, _), t in zip(rows, translated)]

    out = Path(args.output)
    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("w", encoding="utf-8") as f:
        for i, (start, end, text) in enumerate(rows, start=1):
            f.write(f"{i}\n{format_time(start)} --> {format_time(end)}\n{text}\n\n")
    print(f"تم: {out} ({len(rows)} سطر)")
    print("راجع الترجمة باليد قبل النشر.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
