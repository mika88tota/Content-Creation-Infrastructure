# Video_Automation — الفيديو والترجمة

القسم ده بيجمّع كل حاجة: صور + صوت + ترجمة = فيديو جاهز، بأوامر تتكرر على طول.

## الأدوات

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| FFmpeg | القص والدمج وحرق الترجمة وتحويل الصيغ | LGPL-2.1+ / GPL-2.0 | https://github.com/FFmpeg/FFmpeg |
| MoviePy | مونتاج ببايثون | MIT | https://github.com/Zulko/moviepy |
| OBS Studio | تسجيل الشاشة والكاميرا | GPL-2.0 | https://github.com/obsproject/obs-studio |
| Shotcut | مونتاج بتايم لاين لو مش عايز كود | GPL-3.0 | https://github.com/mltframework/shotcut |
| Subtitle Edit | تحرير ومراجعة الترجمة | MIT | https://github.com/SubtitleEdit/subtitleedit |
| FFsubsync | ظبط توقيت الترجمة على الصوت | MIT | https://github.com/smacke/ffsubsync |
| Argos Translate | ترجمة أوفلاين | MIT | https://github.com/argosopentech/argos-translate |
| Transformers | تشغيل موديلات ترجمة وصوت | Apache-2.0 | https://github.com/huggingface/transformers |

## الأوامر الجاهزة

### 1. تجميع فيديو من صور + تعليق صوتي

```
cd Video_Automation
./make-video.sh images.txt ../Audio/out/voice-clean.wav out/video.mp4
```

`images.txt` سطر لكل صورة ومدتها:

```
images/01.png 6
images/02.png 8
images/03.png 5
```

### 2. حرق الترجمة على الفيديو

```
./burn-subs.sh out/video.mp4 out/subs.srt out/video-subtitled.mp4
```

### 3. ترجمة نصية من الصوت

```
python subtitles.py ../Audio/out/voice-clean.wav out/subs.srt --lang ar --model small
```
نفس `Audio/transcribe.py` بس بيتظبط مع باقي الفيديو. لو عايز ترجمة للغة تانية، شوف القسم اللي تحت.

## ترجمة اللغة (Argos Translate)

```
pip install argostranslate
python -c "import argostranslate.package as p; p.update_package_index()"
```

بعدها من بايثون:

```python
from argostranslate import translate
ar = translate.get_language('ar')
en = translate.get_language('en')
print(translate.translate('جملة تجريبية', ar, en))
```

أول مرة محتاج تنزّل حزمة اللغة (Package) من نفس المكتبة. الترجمة الآلية محتاجة مراجعة بشرية دايمًا.

## ملحوظات

- FFmpeg لازم يكون متسطّب على النظام (`ffmpeg -version`).
- `out/` مش بيترفع على GitHub.
- خطوات كاملة من الفكرة للفيديو: `workflows/full-episode.md`.
