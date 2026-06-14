#!/bin/bash

# Setup para Agente de Contenido Social
# Instala dependencias y configura el environment

set -e

echo "🚀 Iniciando setup del Agente de Contenido Social..."
echo ""

# Colores para output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 1. Verificar prerequisitos
echo -e "${YELLOW}[1/5] Verificando prerequisitos...${NC}"

if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker no está instalado${NC}"
    echo "Instálalo desde: https://www.docker.com/"
    exit 1
fi
echo -e "${GREEN}✅ Docker detectado${NC}"

if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js no está instalado${NC}"
    echo "Instálalo desde: https://nodejs.org/"
    exit 1
fi
echo -e "${GREEN}✅ Node.js detectado${NC}"

# 2. Crear archivo .env
echo ""
echo -e "${YELLOW}[2/5] Configurando variables de entorno...${NC}"

if [ ! -f ".env" ]; then
    cat > .env << EOF
# URLs
OLLAMA_URL=http://localhost:11434
OLLAMA_MODEL=qwen:27b

# Redes sociales - Reemplaza con tus tokens
INSTAGRAM_TOKEN=tu_token_instagram_aqui
INSTAGRAM_API_URL=https://graph.instagram.com/v17.0

TIKTOK_TOKEN=tu_token_tiktok_aqui
TIKTOK_API_URL=https://open-api.tiktok.com/v1

LINKEDIN_TOKEN=tu_token_linkedin_aqui
LINKEDIN_API_URL=https://api.linkedin.com/v2

# Configuración
CONTENT_TOPIC=tecnología, startups, IA
TIMEZONE=America/Santiago
LOG_LEVEL=info
EOF
    echo -e "${GREEN}✅ Archivo .env creado${NC}"
    echo "⚠️  IMPORTANTE: Edita .env y agrega tus tokens de API"
else
    echo -e "${GREEN}✅ Archivo .env ya existe${NC}"
fi

# 3. Instalar dependencias Node
echo ""
echo -e "${YELLOW}[3/5] Instalando dependencias...${NC}"

if [ ! -d "node_modules" ]; then
    npm install 2>/dev/null
    echo -e "${GREEN}✅ Dependencias instaladas${NC}"
else
    echo -e "${GREEN}✅ Dependencias ya están instaladas${NC}"
fi

# 4. Verificar Ollama
echo ""
echo -e "${YELLOW}[4/5] Verificando Ollama...${NC}"

if ! curl -s http://localhost:11434/api/tags > /dev/null; then
    echo -e "${YELLOW}⚠️  Ollama no está corriendo${NC}"
    echo "Inicia Ollama con: ollama serve"
else
    echo -e "${GREEN}✅ Ollama está disponible${NC}"

    # Verificar que el modelo existe
    if curl -s http://localhost:11434/api/tags | grep -q "qwen:27b"; then
        echo -e "${GREEN}✅ Modelo Qwen 27B encontrado${NC}"
    else
        echo -e "${YELLOW}⚠️  Modelo Qwen 27B no encontrado${NC}"
        echo "Descárgalo con: ollama pull qwen:27b"
    fi
fi

# 5. Crear estructura de carpetas
echo ""
echo -e "${YELLOW}[5/5] Creando estructura de carpetas...${NC}"

mkdir -p logs
mkdir -p data
mkdir -p outputs
echo -e "${GREEN}✅ Carpetas creadas${NC}"

echo ""
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Setup completado exitosamente${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""
echo "Próximos pasos:"
echo "1. Edita .env con tus tokens"
echo "2. Inicia Ollama: ollama serve"
echo "3. Corre el workflow: ./run.sh"
echo ""
