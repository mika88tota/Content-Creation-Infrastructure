#!/usr/bin/env python3
"""شيل خلفية صورة باستخدام rembg (MIT).

الاستخدام:
    python remove-bg.py input.png output.png

أول مرة بينزّل موديل صغير أوتوماتيك.
"""
import sys
from pathlib import Path


def main() -> int:
    if len(sys.argv) < 3:
        print("الاستخدام: python remove-bg.py input.png output.png")
        return 1

    src, dst = Path(sys.argv[1]), Path(sys.argv[2])
    if not src.exists():
        print(f"الصورة مش موجودة: {src}")
        return 1

    try:
        from rembg import remove
        from PIL import Image
    except ImportError:
        print("محتاج rembg و pillow. شغّل ./setup.sh وبعدين source .venv/bin/activate")
        return 1

    print(f"بيشتغل على: {src}")
    with Image.open(src) as img:
        result = remove(img)
    dst.parent.mkdir(parents=True, exist_ok=True)
    result.save(dst)
    print(f"تم: {dst} (خلفية شفافة)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
