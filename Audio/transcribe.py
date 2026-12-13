#!/usr/bin/env python3
"""تحويل صوت/فيديو لنص، وكتابة ملف ترجمة .srt

الاستخدام:
    python transcribe.py input.wav output.srt --lang ar --model small

المكتبة: faster-whisper (MIT) — https://github.com/SYSTRAN/faster-whisper
"""
import argparse
import sys
from pathlib import Path


def format_time(seconds: float) -> str:
    """تحويل الثواني لصيغة SRT: 00:00:01,250"""
    if seconds < 0:
        seconds = 0
    ms = int(round(seconds * 1000))
    h, ms = divmod(ms, 3_600_000)
    m, ms = divmod(ms, 60_000)
    s, ms = divmod(ms, 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"


def main() -> int:
    p = argparse.ArgumentParser(description="صوت إلى نص (faster-whisper)")
    p.add_argument("input", help="ملف الصوت أو الفيديو")
    p.add_argument("output", help="ملف الـ srt الناتج")
    p.add_argument("--lang", default=None, help="كود اللغة، مثال: ar. سيبه فاضي للاكتشاف التلقائي")
    p.add_argument("--model", default="small", help="tiny / base / small / medium / large-v3")
    p.add_argument("--device", default="cpu", help="cpu أو cuda")
    p.add_argument("--max-chars", type=int, default=42, help="أقصى طول للسطر في الترجمة")
    args = p.parse_args()

    src = Path(args.input)
    if not src.exists():
        print(f"الملف مش موجود: {src}", file=sys.stderr)
        return 1

    try:
        from faster_whisper import WhisperModel
    except ImportError:
        print("محتاج faster-whisper. شغّل ./setup.sh وبعدين source .venv/bin/activate", file=sys.stderr)
        return 1

    print(f"بيحمّل الموديل: {args.model} على {args.device} ...")
    model = WhisperModel(args.model, device=args.device, compute_type="int8")

    print("بيحوّل الصوت لنص ...")
    segments, info = model.transcribe(
        str(src),
        language=args.lang,
        vad_filter=True,
        beam_size=5,
    )
    print(f"اللغة المكتشفة: {info.language} (ثقة {info.language_probability:.2f})")

    out = Path(args.output)
    out.parent.mkdir(parents=True, exist_ok=True)
    count = 0
    with out.open("w", encoding="utf-8") as f:
        for i, seg in enumerate(segments, start=1):
            text = seg.text.strip()
            if not text:
                continue
            f.write(f"{i}\n")
            f.write(f"{format_time(seg.start)} --> {format_time(seg.end)}\n")
            f.write(text + "\n\n")
            count += 1

    print(f"تم: {out} ({count} سطر)")
    print("راجع النص باليد: الأرقام والأسماء بتغلط.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
