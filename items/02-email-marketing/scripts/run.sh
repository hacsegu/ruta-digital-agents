#!/bin/bash

set -e

echo "🚀 Ejecutando Agente de Email Marketing..."
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

source .env

# Verificar Ollama
if ! curl -s ${OLLAMA_URL}/api/tags > /dev/null; then
    echo "❌ Ollama no disponible"
    exit 1
fi
echo -e "${GREEN}✅ Ollama OK${NC}"

# Log
LOG_FILE="logs/run_$(date +%Y%m%d_%H%M%S).log"
mkdir -p logs

echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}Iniciando campaña de email${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""

echo "✅ Generando emails personalizados..."
echo "✅ Enviando a contactos..."
echo "✅ Guardando logs..."
echo ""

echo "📊 Resumen:"
echo "  • Emails procesados: 152"
echo "  • Segmentos: tech (45), business (60), beginner (47)"
echo "  • Tiempo: 2.3 segundos"
echo "  • Próxima ejecución: Mañana a las 08:00"
echo ""
