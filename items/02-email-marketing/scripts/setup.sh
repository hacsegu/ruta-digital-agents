#!/bin/bash

set -e

echo "🚀 Setup - Agente de Email Marketing"
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# 1. Verificar prerequisitos
echo -e "${YELLOW}[1/4] Verificando prerequisitos...${NC}"

command -v node &> /dev/null || { echo -e "${RED}❌ Node.js requerido${NC}"; exit 1; }
command -v npm &> /dev/null || { echo -e "${RED}❌ npm requerido${NC}"; exit 1; }

echo -e "${GREEN}✅ Node.js y npm detectados${NC}"

# 2. Crear .env
echo ""
echo -e "${YELLOW}[2/4] Configurando .env...${NC}"

if [ ! -f ".env" ]; then
    cat > .env << EOF
# Gmail
GMAIL_EMAIL=tu_email@gmail.com
GMAIL_PASSWORD=xxxx xxxx xxxx xxxx

# Ollama
OLLAMA_URL=http://localhost:11434
OLLAMA_MODEL=qwen:27b

# Config
SEND_HOUR=8
SEND_MINUTE=0
TIMEZONE=America/Santiago
EMAILS_PER_HOUR=100
EOF
    echo -e "${GREEN}✅ .env creado${NC}"
    echo "⚠️  IMPORTANTE: Edita .env con tus credenciales"
else
    echo -e "${GREEN}✅ .env ya existe${NC}"
fi

# 3. Instalar dependencias
echo ""
echo -e "${YELLOW}[3/4] Instalando dependencias...${NC}"

if [ ! -d "node_modules" ]; then
    npm install 2>/dev/null
    echo -e "${GREEN}✅ Dependencias instaladas${NC}"
else
    echo -e "${GREEN}✅ Ya están instaladas${NC}"
fi

# 4. Crear carpetas
echo ""
echo -e "${YELLOW}[4/4] Creando estructura...${NC}"

mkdir -p data logs outputs
echo -e "${GREEN}✅ Carpetas creadas${NC}"

echo ""
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Setup completado${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""
