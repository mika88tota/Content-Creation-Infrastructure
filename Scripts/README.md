# Scripts — الأفكار والبحث والكتابة

هنا بنحوّل الموضوع الخام لفكرة، وبعدين بحث، وبعدين سكريبت جاهز للتصوير أو للتعليق الصوتي.

## الأدوات

| الأداة | بتعمل إيه | الرخصة | الريبو |
|---|---|---|---|
| Ollama | بيشغّل موديل لغوي على جهازك، أوفلاين | MIT | https://github.com/ollama/ollama |
| llama.cpp | نفس الفكرة، أخف وأسرع على المعالج | MIT | https://github.com/ggml-org/llama.cpp |
| Fabric | قوالب أوامر جاهزة للكتابة والتحليل | MIT | https://github.com/danielmiessler/Fabric |
| GPT Researcher | تقرير بحث من الويب | Apache-2.0 | https://github.com/assafelovic/gpt-researcher |
| STORM | مقال طويل من مصادر | MIT | https://github.com/stanford-oval/storm |
| Crawl4AI | سحب نص الصفحات | Apache-2.0 | https://github.com/unclecode/crawl4ai |
| MarkItDown | تحويل PDF و Office لنص | MIT | https://github.com/microsoft/markitdown |

## أول مرة

```
cd Scripts
./setup.sh
source .venv/bin/activate
```

ومحتاج كمان Ollama متسطّب على جهازك: نزّله من `https://ollama.com/download`، وبعد كده:

```
ollama pull qwen2.5:7b
ollama run qwen2.5:7b
```

أي موديل تاني ينفع. `ollama list` بيوريك اللي متحمّل عندك.

## القوالب

الترتيب اللي بنمشي بيه:

1. `prompts/01-idea.md` — 10 أفكار، تختار منهم 3.
2. `prompts/02-research.md` — أسئلة البحث ومصادر تتأكد منها.
3. `prompts/03-outline.md` — هيكل السكريبت.
4. `prompts/04-script.md` — السكريبت الكامل.
5. `prompts/05-title-hook.md` — العنوان وأول 5 ثواني.

والخطوات مشروحة بالتفصيل في `workflows/idea-to-script.md`.

## قواعد

- الموديل المحلي بيغلط. أي رقم أو اسم أو مصدر بيتكتب في السكريبت لازم يتأكد منه بنفسك.
- لو استخدمت أداة بتحتاج إنترنت (زي البحث)، احترم حدود الموقع، ومتعملش سحب كامل.
- احفظ الشغل في `Scripts/out/` — المجلد ده مش بيترفع على GitHub (موجود في `.gitignore`).
