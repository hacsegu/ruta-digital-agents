#!/bin/bash

echo "🧹 Limpiando archivos..."
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

read -p "¿Continuar? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelado"
    exit 1
fi

echo ""

if [ -d "logs" ]; then
    echo -e "${YELLOW}Eliminando logs...${NC}"
    rm -rf logs/*.log
    echo -e "${GREEN}✅${NC}"
fi

if [ -d "outputs" ]; then
    echo -e "${YELLOW}Eliminando outputs...${NC}"
    rm -f outputs/*.json
    echo -e "${GREEN}✅${NC}"
fi

echo ""
echo -e "${GREEN}Limpieza completada${NC}"
