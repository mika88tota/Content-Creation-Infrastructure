# Visuals — الصور

هنا توليد الصور، وشيل الخلفية، ومراجعة الصورة قبل ما تتحط على الفيديو.

## الأدوات

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| ComfyUI | توليد صور بعُقد، الأشهر في الشغل المنظم | GPL-3.0 | https://github.com/Comfy-Org/ComfyUI |
| InvokeAI | توليد صور بواجهة أبسط | Apache-2.0 | https://github.com/invoke-ai/InvokeAI |
| Diffusers | مكتبة بايثون لتشغيل موديلات الصور والفيديو | Apache-2.0 | https://github.com/huggingface/diffusers |
| rembg | شيل خلفية الصور | MIT | https://github.com/danielgatis/rembg |
| LTX-Video | توليد فيديو قصير من نص | Apache-2.0 | https://github.com/Lightricks/LTX-Video |

## مهم قبل ما تبدأ

- ComfyUI و InvokeAI محتاجين كارت شاشة (6-8 جيجا تنفع)، وبيشتغلوا على المعالج بس ببطء شديد.
- سطّبهم من صفحاتهم الرسمية، مش من أي مكان تاني:
  - ComfyUI: `https://github.com/Comfy-Org/ComfyUI` (فيه نسخة Desktop للويندوز).
  - InvokeAI: `https://github.com/invoke-ai/InvokeAI` (`pip install invokeai` حسب تعليمات الريبو).
- موديلات الصور (Checkpoints) بتنزّل من Hugging Face، وكل موديل ليه رخصته. اتأكد من رخصة الموديل قبل الاستخدام التجاري.

## شيل الخلفية (بيشتغل على المعالج، من غير كارت شاشة)

```
cd Visuals
./setup.sh
source .venv/bin/activate
python remove-bg.py input.png output.png
```

أول مرة هينزّل موديل صغير أوتوماتيك (تقريبًا 170 ميجا).

## نصايح للصور المصغرة (Thumbnails)

شوف `workflows/thumbnail.md`.
