# وركفلو كامل: حلقة من الفكرة للنشر

ده الترتيب الكامل، وكل خطوة ليها ملف في الريبو.

| # | الخطوة | المكان | الوقت |
|---|---|---|---|
| 1 | الفكرة | `Scripts/prompts/01-idea.md` | 10 د |
| 2 | البحث | `Scripts/prompts/02-research.md` | 30 د |
| 3 | الهيكل | `Scripts/prompts/03-outline.md` | 10 د |
| 4 | السكريبت | `Scripts/prompts/04-script.md` | 30 د |
| 5 | الصوت | `Audio/workflows/voice-from-script.md` | 20 د |
| 6 | الصور | `Visuals/workflows/thumbnail.md` | 30 د |
| 7 | الفيديو | الأمر تحت | 10 د |
| 8 | الترجمة | الأمر تحت | 15 د |
| 9 | المراجعة | تحت | 20 د |

## 7. الفيديو

```
cd Video_Automation
mkdir -p images out
# حط صورك في images/ واكتب ملف images.txt
./make-video.sh images.txt ../Audio/out/voice-clean.wav out/video.mp4
```

## 8. الترجمة

```
python subtitles.py ../Audio/out/voice-clean.wav out/subs.srt --lang ar --model small
./burn-subs.sh out/video.mp4 out/subs.srt out/video-subtitled.mp4
```

## 9. المراجعة قبل النشر

- اتفرج على الفيديو كامل، بالسماعات.
- راجع الترجمة سطر سطر: الأرقام والأسماء.
- اتأكد إن أول 5 ثواني فيهم سبب يخلي المشاهد يكمل.
- شوف إن مفيش مفتاح أو ملف خاص اتزحلق في `git status` قبل أي commit.
- صدّر نسخة عمودية (9:16) للسوشيال لو محتاج:
  ```
  ffmpeg -i out/video-subtitled.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920" out/vertical.mp4
  ```
