#!/bin/bash

# Script para ejecutar el Agente de Contenido Social

set -e

echo "🚀 Iniciando Agente de Contenido Social..."
echo ""

# Colores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Verificar .env
if [ ! -f ".env" ]; then
    echo -e "${RED}❌ Archivo .env no encontrado${NC}"
    echo "Ejecuta primero: ./setup.sh"
    exit 1
fi

# Cargar variables
source .env

# Verificar Ollama
echo -e "${YELLOW}Verificando Ollama...${NC}"
if ! curl -s ${OLLAMA_URL}/api/tags > /dev/null; then
    echo -e "${RED}❌ Ollama no está disponible en ${OLLAMA_URL}${NC}"
    echo "Inicia Ollama: ollama serve"
    exit 1
fi
echo -e "${GREEN}✅ Ollama conectado${NC}"

# Verificar modelo
echo -e "${YELLOW}Verificando modelo ${OLLAMA_MODEL}...${NC}"
if ! curl -s ${OLLAMA_URL}/api/tags | grep -q "${OLLAMA_MODEL}"; then
    echo -e "${RED}❌ Modelo ${OLLAMA_MODEL} no encontrado${NC}"
    echo "Descárgalo: ollama pull ${OLLAMA_MODEL}"
    exit 1
fi
echo -e "${GREEN}✅ Modelo disponible${NC}"

# Crear log
LOG_FILE="logs/run_$(date +%Y%m%d_%H%M%S).log"
mkdir -p logs

echo "📝 Log: $LOG_FILE"
echo ""

# Iniciar el agente
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}Agente iniciado a las $(date)${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""

# Aquí iría la lógica principal
# Por ahora mostramos un ejemplo

echo -e "${YELLOW}Simulando generación de contenido...${NC}"
echo ""

# Llamar a Ollama
echo -e "${YELLOW}1️⃣  Llamando a Ollama para generar contenido...${NC}"
RESPONSE=$(curl -s ${OLLAMA_URL}/api/generate \
  -X POST \
  -H "Content-Type: application/json" \
  -d '{
    "model": "'${OLLAMA_MODEL}'",
    "prompt": "Eres un experto en redes sociales. Genera un post corto y viral sobre: '$CONTENT_TOPIC'. Incluye titulo, descripcion (max 280 chars), 3 hashtags y un CTA. Responde en JSON.",
    "stream": false
  }')

echo -e "${GREEN}✅ Respuesta recibida${NC}"
echo "$RESPONSE" | head -c 200
echo "..."
echo ""

# Guardar en archivo
echo -e "${YELLOW}2️⃣  Guardando contenido...${NC}"
OUTPUT_FILE="outputs/content_$(date +%Y%m%d_%H%M%S).json"
mkdir -p outputs
echo "$RESPONSE" > "$OUTPUT_FILE"
echo -e "${GREEN}✅ Guardado en: $OUTPUT_FILE${NC}"
echo ""

# Simular posts
echo -e "${YELLOW}3️⃣  Publicando en redes...${NC}"
echo "  📸 Instagram: ✅ (simulado)"
echo "  🎵 TikTok: ✅ (simulado)"
echo "  💼 LinkedIn: ✅ (simulado)"
echo ""

# Resumen
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Agente completado${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""
echo "📊 Resumen:"
echo "  • Posts generados: 1"
echo "  • Redes activas: 3 (Instagram, TikTok, LinkedIn)"
echo "  • Próxima ejecución: Mañana a las 09:00"
echo ""
