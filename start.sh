#!/usr/bin/env bash
set -e

if [ ! -f .env ]; then
  echo "ملف .env غير موجود. يتم إنشاء نسخة افتراضية..."
  cat <<EOF > .env
OPENAI_API_KEY=your_openai_key_here
GEMINI_API_KEY=your_gemini_key_here
OLLAMA_URL=http://ollama:11434
SD_WEBUI_URL=http://host.docker.internal:7860
EOF
fi

echo "1) تشغيل الحاويات..."
docker compose up -d --build

echo "2) انتظار تشغيل Ollama..."
sleep 5

echo "3) تحميل النماذج المفتوحة المصدر (Qwen3 & Qwen3-Coder)..."
docker exec -it ai-ollama ollama pull qwen3:8b
docker exec -it ai-ollama ollama pull qwen3-coder:7b

echo "تم التشغيل بنجاح!"
echo "- الموقع الموحد:     http://localhost:3000"
echo "- Open WebUI:       http://localhost:3001"
echo "- توثيق الـ API:    http://localhost:8000/docs"
