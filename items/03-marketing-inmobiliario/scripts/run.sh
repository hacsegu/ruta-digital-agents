#!/bin/bash

set -e

echo "🚀 Ejecutando Sistema Marketing Inmobiliario"
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Verificar input
if [ -z "$1" ]; then
    echo "❌ Uso: ./run.sh propiedad.json"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "❌ Archivo no encontrado: $1"
    exit 1
fi

source .env

echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo "Propiedad: $1"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""

# Agente 1: PDF
echo -e "${YELLOW}[1/3] Agente 1: Generando PDF...${NC}"
python3 agentes/1_pdf_generator.py "$1"
echo -e "${GREEN}✅ PDF generado${NC}"
echo ""

# Agente 2: Imágenes
echo -e "${YELLOW}[2/3] Agente 2: Generando imágenes...${NC}"
python3 agentes/2_image_generator.py "$1"
echo -e "${GREEN}✅ Imágenes generadas${NC}"
echo ""

# Agente 3: Video
echo -e "${YELLOW}[3/3] Agente 3: Generando video...${NC}"
python3 agentes/3_video_generator.py "$1"
echo -e "${GREEN}✅ Video generado${NC}"
echo ""

# Resumen
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Sistema completado${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""
echo "📁 Outputs guardados en: outputs/"
echo ""
ls -lh outputs/
echo ""
