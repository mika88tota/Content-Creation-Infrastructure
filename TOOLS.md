# الأدوات: قائمة متحققة

كل أداة هنا اتأكدت من وجودها على GitHub ومن رخصتها من GitHub API يوم **2026-12-13**. الرخصة لازم تكون MIT أو Apache-2.0 أو GPL (FFmpeg رخصته LGPL/GPL وبرضه مجاني ومفتوح المصدر). مفيش أداة مدفوعة في القائمة.

## Scripts — الأفكار والبحث والكتابة

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| Ollama | بيشغّل موديلات لغوية مجانية على جهازك، وبيشتغل أوفلاين | MIT | https://github.com/ollama/ollama |
| llama.cpp | نفس الفكرة بس أخف، بيشتغل على معالج عادي | MIT | https://github.com/ggml-org/llama.cpp |
| Fabric | مكتبة قوالب أوامر (Prompts) جاهزة للكتابة والتحليل | MIT | https://github.com/danielmiessler/Fabric |
| GPT Researcher | بيعمل تقرير بحث من نتائج الويب | Apache-2.0 | https://github.com/assafelovic/gpt-researcher |
| STORM | بيكتب مقال طويل من مصادر، بستايل تقرير | MIT | https://github.com/stanford-oval/storm |
| Crawl4AI | بيسحب نص الصفحات بشكل مرتب للموديل | Apache-2.0 | https://github.com/unclecode/crawl4ai |
| MarkItDown | بيحوّل PDF و Word و PowerPoint لنص نضيف | MIT | https://github.com/microsoft/markitdown |

## Audio — الصوت والكلام

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| Piper | تحويل نص لصوت سريع وأوفلاين، وفيه أصوات عربية (`ar_JO`) | GPL-3.0 | https://github.com/OHF-Voice/piper1-gpl |
| Chatterbox | تحويل نص لصوت بتعبير، متعدد اللغات | MIT | https://github.com/resemble-ai/chatterbox |
| Kokoro | تحويل نص لصوت خفيف بجودة حلوة | Apache-2.0 | https://github.com/hexgrad/kokoro |
| F5-TTS | تحويل نص لصوت بصوت شخص (Voice cloning) | MIT | https://github.com/SWivid/F5-TTS |
| Whisper | تحويل الكلام لنص، بيفهم عربي | MIT | https://github.com/openai/whisper |
| faster-whisper | نفس Whisper بس أسرع بكتير للملفات الطويلة | MIT | https://github.com/SYSTRAN/faster-whisper |
| whisper.cpp | Whisper بلغة C++، بيشتغل على معالج ضعيف | MIT | https://github.com/ggml-org/whisper.cpp |
| Silero VAD | بيحدد أجزاء الكلام وبيقطع السكوت | MIT | https://github.com/snakers4/silero-vad |
| Ultimate Vocal Remover | بيفصل الصوت عن الموسيقى | GPL-3.0 | https://github.com/Anjok07/ultimatevocalremovergui |
| Audacity | تحرير وتنضيف الصوت باليد | GPL-2.0+ | https://github.com/audacity/audacity |

## Visuals — الصور

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| ComfyUI | توليد صور بعُقد (Nodes)، الأشهر في الشغل المنظم | GPL-3.0 | https://github.com/Comfy-Org/ComfyUI |
| InvokeAI | توليد صور بواجهة أبسط من ComfyUI | Apache-2.0 | https://github.com/invoke-ai/InvokeAI |
| Diffusers | مكتبة بايثون لتشغيل موديلات الصور والفيديو | Apache-2.0 | https://github.com/huggingface/diffusers |
| rembg | شيل خلفية الصور | MIT | https://github.com/danielgatis/rembg |
| LTX-Video | توليد فيديو قصير من نص | Apache-2.0 | https://github.com/Lightricks/LTX-Video |

## Video_Automation — الفيديو والترجمة

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| FFmpeg | محرك القص والدمج وحرق الترجمة وتحويل الصيغ | LGPL-2.1+ / GPL-2.0 | https://github.com/FFmpeg/FFmpeg |
| MoviePy | مونتاج ببايثون: صور + صوت + ترجمة = فيديو | MIT | https://github.com/Zulko/moviepy |
| OBS Studio | تسجيل الشاشة والكاميرا | GPL-2.0 | https://github.com/obsproject/obs-studio |
| Shotcut | مونتاج بتايم لاين (لو مش عايز كود) | GPL-3.0 | https://github.com/mltframework/shotcut |
| Subtitle Edit | تحرير ومراجعة ملفات الترجمة | MIT | https://github.com/SubtitleEdit/subtitleedit |
| FFsubsync | بيظبط توقيت الترجمة على الصوت | MIT | https://github.com/smacke/ffsubsync |
| Argos Translate | ترجمة أوفلاين بين لغات كتير | MIT | https://github.com/argosopentech/argos-translate |
| Transformers | مكتبة بتشغّل موديلات الترجمة والصوت (زي NLLB) | Apache-2.0 | https://github.com/huggingface/transformers |

## أدوات اتشالت من القائمة (وليه)

اتشالت عشان الرخصة مش من ضمن المسموح، أو الريبو متوقف:

- `coqui-ai/TTS` — رخصته MPL-2.0، والريبو متوقف. البديل: Piper أو Chatterbox.
- `m-bain/whisperX` — رخصته BSD-2-Clause.
- `LibreTranslate` — رخصته AGPL-3.0. البديل: Argos Translate.
- `Sanster/IOPaint` و `rhasspy/piper` و `facebookresearch/demucs` — ريبوهات متوقفة (Archived). البديل لـ Piper: `OHF-Voice/piper1-gpl`.
