# خط الإنتاج كامل: من الفكرة للفيديو

ده الترتيب اللي بنشتغل بيه. كل خطوة ليها ملف جاهز، فمش بتبدأ من الصفر.

## 1. الفكرة (5 دقايق)

- افتح `Scripts/prompts/01-idea.md` واملا مكان `[الموضوع]`.
- شغّل الموديل محليًا بـ Ollama:
  ```
  ollama run qwen2.5:7b
  ```
  (أي موديل عندك في Ollama ينفع. `ollama list` بيوريك اللي متحمّل.)
- الصق القالب، واختار 3 أفكار من اللي طلعوا.

## 2. البحث (10-20 دقيقة)

- `Scripts/prompts/02-research.md` بيطلع لك أسئلة البحث.
- سحب المحتوى: `crawl4ai` للصفحات، و `markitdown` للملفات:
  ```
  markitdown ملف.pdf > نص.txt
  ```
- التقرير: GPT Researcher أو STORM، ولازم تراجع أي رقم أو مصدر بنفسك قبل ما تستخدمه.

## 3. السكريبت (15 دقيقة)

- `Scripts/prompts/03-outline.md` للهيكل.
- `Scripts/prompts/04-script.md` للسكريبت الكامل، مقسّم بمشاهد وبتوقيت تقريبي.
- `Scripts/prompts/05-title-hook.md` للعنوان والأول 5 ثواني.
- احفظ الناتج: `Scripts/out/script.md` (المجلد ده مش بيترفع على GitHub).

## 4. الصوت

```
cd Audio
./setup.sh
PIPER_VOICE=/path/to/ar_JO-kareem-medium.onnx ./tts.sh ../Scripts/out/script.md out/voice.wav
./clean-audio.sh out/voice.wav out/voice-clean.wav
```
الصوت بيتظبط على -16 LUFS، وده المستوى المناسب ليوتيوب والسوشيال.

## 5. الصور

- الصور: ComfyUI أو InvokeAI (شوف `Visuals/README.md`).
- شيل الخلفية:
  ```
  cd Visuals && ./setup.sh && source .venv/bin/activate
  python remove-bg.py input.png output.png
  ```

## 6. الفيديو

```
cd Video_Automation
./setup.sh
./make-video.sh images.txt out/voice-clean.wav out/video.mp4
```
`images.txt` فيه سطر لكل صورة ومدتها بالثواني.

## 7. الترجمة النصية

```
source .venv/bin/activate
python subtitles.py out/voice-clean.wav out/subs.srt --lang ar
./burn-subs.sh out/video.mp4 out/subs.srt out/video-subtitled.mp4
```

## 8. الترجمة للغة تانية (اختياري)

```
python -c "import argostranslate.package as p; p.update_package_index()"   # مرة واحدة
```
وبعدها استخدم `argos-translate-cli` أو من بايثون، وشوف `Video_Automation/README.md`.

## 9. المراجعة قبل النشر

- اتفرج على الفيديو كامل بالصوت.
- راجع الأرقام والأسماء والمصادر.
- راجع الترجمة العربية باليد، خصوصًا الأسماء والمصطلحات.
- اتأكد إن مفيش ملف `.env` أو مفتاح اترفع بالغلط: `git status` قبل أي commit.
