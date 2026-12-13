# Audio — الصوت والكلام

القسم ده فيه حاجتين: تحويل النص لصوت (TTS)، وتحويل الصوت لنص (Transcription)، ومعاهم تنضيف الصوت.

## الأدوات

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| Piper | نص لصوت سريع وأوفلاين، وفيه أصوات عربية | GPL-3.0 | https://github.com/OHF-Voice/piper1-gpl |
| Chatterbox | نص لصوت بتعبير، متعدد اللغات | MIT | https://github.com/resemble-ai/chatterbox |
| Kokoro | نص لصوت خفيف بجودة حلوة | Apache-2.0 | https://github.com/hexgrad/kokoro |
| F5-TTS | نص لصوت بصوت شخص معيّن | MIT | https://github.com/SWivid/F5-TTS |
| Whisper | صوت لنص، بيفهم عربي | MIT | https://github.com/openai/whisper |
| faster-whisper | نفس Whisper بس أسرع للملفات الطويلة | MIT | https://github.com/SYSTRAN/faster-whisper |
| whisper.cpp | Whisper بيشتغل على معالج ضعيف | MIT | https://github.com/ggml-org/whisper.cpp |
| Silero VAD | بيحدد أجزاء الكلام ويقطع السكوت | MIT | https://github.com/snakers4/silero-vad |
| Ultimate Vocal Remover | بيفصل الصوت عن الموسيقى | GPL-3.0 | https://github.com/Anjok07/ultimatevocalremovergui |
| Audacity | تحرير وتنضيف الصوت باليد | GPL-2.0+ | https://github.com/audacity/audacity |

## أول مرة

```
cd Audio
./setup.sh
source .venv/bin/activate
```

## تحويل السكريبت لصوت (Piper)

Piper محتاج ملف موديل (`.onnx`) وملف إعداداته. الأصوات موجودة هنا: `https://huggingface.co/rhasspy/piper-voices`
وفيه أصوات عربية تحت `ar/ar_JO/` (زي `kareem` و `clartts`).

نزّل ملفين: الموديل `.onnx` و `.onnx.json` اللي جنبه، وحطهم في مجلد عندك، وبعد كده:

```
PIPER_VOICE=/path/to/ar_JO-kareem-medium.onnx ./tts.sh out/script.txt out/voice.wav
```

ملحوظة: جودة الصوت العربي في Piper كويسة وواضحة، بس مش بتعبير كلام البشر. لو محتاج تعبير أكتر، جرّب Chatterbox (بياخد وقت أطول).

## تنضيف الصوت

```
./clean-audio.sh out/voice.wav out/voice-clean.wav
```
بيعمل: قطع الترددات الواطية، تقليل النويز، وظبط الصوت على -16 LUFS (المستوى المظبوط ليوتيوب).

## تحويل الصوت لنص

```
python transcribe.py out/voice-clean.wav out/subs.srt --lang ar --model small
```

- `--model`: `tiny` أسرع وأقل دقة، `small` وسط، `medium` أدق وأبطأ.
- `--lang ar` للعربي، أو سيبها فاضية عشان يكتشف اللغة لوحده.
- بيكتب ملف `.srt` جاهز للفيديو.

## نصائح عربي

- الأرقام والمصطلحات الأجنبية بتغلط كتير في التحويل، راجعها.
- لو الصوت فيه موسيقى في الخلفية، افصلها الأول بـ Ultimate Vocal Remover قبل التحويل.
- سجّل بصوت واضح وفي مكان هادي. تحسين التسجيل بيوفر وقت أكتر من أي أداة.
