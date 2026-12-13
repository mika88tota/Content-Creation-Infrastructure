# وركفلو: من السكريبت للتعليق الصوتي

**الوقت المتوقع:** 20 دقيقة (غير وقت تنزيل الموديل).

1. **جهّز البيئة**
   ```
   cd Audio && ./setup.sh && source .venv/bin/activate
   ```

2. **جهّز النص**
   - من `../Scripts/out/script.md` خد **التعليق الصوتي بس**، وشيل أي حاجة مكتوبة "(يظهر على الشاشة)".
   - احفظه في `Audio/out/script.txt`.

3. **نزّل صوت عربي**
   - افتح `https://huggingface.co/rhasspy/piper-voices` وادخل على `ar/ar_JO/`.
   - نزّل ملف `.onnx` وملف `.onnx.json` اللي جنبه، وحطهم في `Audio/voices/`.

4. **حوّل النص لصوت**
   ```
   PIPER_VOICE=voices/ar_JO-kareem-medium.onnx ./tts.sh out/script.txt out/voice.wav
   ```

5. **نضّف الصوت**
   ```
   ./clean-audio.sh out/voice.wav out/voice-clean.wav
   ```

6. **اسمع الملف كامل** — لازم تسمعه بنفسك قبل ما يتحط على الفيديو. لو فيه كلمة غلط، عدّلها في النص وأعد التوليد.

7. **طلع الترجمة النصية** (هتحتاجها في الفيديو)
   ```
   python transcribe.py out/voice-clean.wav out/subs.srt --lang ar --model small
   ```

8. **بعد كده:** الفيديو في `../../Video_Automation/README.md`.

## لو الصوت مش عاجبك

- **أوضح:** جرّب موديل أكبر (medium أو high) لنفس الصوت.
- **أكتر تعبير:** Chatterbox أو F5-TTS، بس أبطأ وأصعب في التسطيب.
- **صوتك انت:** سجّل بنفسك (أحسن حل دايمًا)، ونضّفه بـ `clean-audio.sh`.
