#!/bin/bash

set -e

echo "🚀 Setup - Sistema Marketing Inmobiliario"
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# 1. Verificar prerequisitos
echo -e "${YELLOW}[1/5] Verificando prerequisitos...${NC}"

command -v python3 &> /dev/null || { echo -e "${RED}❌ Python 3 requerido${NC}"; exit 1; }
command -v ffmpeg &> /dev/null || { echo -e "${RED}❌ FFmpeg requerido${NC}"; exit 1; }

echo -e "${GREEN}✅ Python3 y FFmpeg detectados${NC}"

# 2. Crear .env
echo ""
echo -e "${YELLOW}[2/5] Configurando .env...${NC}"

if [ ! -f ".env" ]; then
    cat > .env << EOF
# Ollama
OLLAMA_URL=http://localhost:11434
OLLAMA_MODEL=qwen:27b

# Stable Diffusion (opcional)
STABLE_DIFFUSION_URL=http://localhost:7860

# Rutas
FFMPEG_PATH=$(which ffmpeg)
OUTPUT_FOLDER=./outputs
ASSETS_FOLDER=./assets

# Config
ENABLE_NARRATION=true
VIDEO_FPS=30
VIDEO_QUALITY=high
EOF
    echo -e "${GREEN}✅ .env creado${NC}"
else
    echo -e "${GREEN}✅ .env ya existe${NC}"
fi

# 3. Instalar dependencias Python
echo ""
echo -e "${YELLOW}[3/5] Instalando dependencias Python...${NC}"

pip install -q moviepy pillow reportlab pyttsx3 opencv-python requests 2>/dev/null

echo -e "${GREEN}✅ Dependencias instaladas${NC}"

# 4. Crear estructura
echo ""
echo -e "${YELLOW}[4/5] Creando carpetas...${NC}"

mkdir -p {outputs,assets/{fonts,music,logos},data,logs,agentes/{1,2,3}}

echo -e "${GREEN}✅ Carpetas creadas${NC}"

# 5. Verificar Ollama
echo ""
echo -e "${YELLOW}[5/5] Verificando Ollama...${NC}"

if curl -s http://localhost:11434/api/tags > /dev/null; then
    echo -e "${GREEN}✅ Ollama disponible${NC}"
else
    echo -e "${YELLOW}⚠️  Ollama no está corriendo (puedes agregarlo luego)${NC}"
fi

echo ""
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Setup completado${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""
echo "Próximos pasos:"
echo "1. Coloca tus assets en: assets/logos/, assets/music/"
echo "2. Corre: ./run.sh propiedad.json"
echo ""
