#!/bin/bash

# Clean script - Limpia logs y datos temporales

echo "🧹 Limpiando archivos temporales..."
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Preguntar confirmación
read -p "¿Estás seguro de que quieres limpiar logs y datos? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelado"
    exit 1
fi

echo ""

# Limpiar logs
if [ -d "logs" ]; then
    echo -e "${YELLOW}Eliminando logs...${NC}"
    rm -rf logs/*.log
    echo -e "${GREEN}✅ Logs eliminados${NC}"
fi

# Limpiar outputs (mantener estructura)
if [ -d "outputs" ]; then
    echo -e "${YELLOW}Eliminando outputs...${NC}"
    rm -f outputs/*.json
    echo -e "${GREEN}✅ Outputs eliminados${NC}"
fi

# Limpiar caché de node_modules si es muy grande
if [ -d "node_modules" ]; then
    read -p "¿Limpiar node_modules? (s/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Ss]$ ]]; then
        echo -e "${YELLOW}Eliminando node_modules...${NC}"
        rm -rf node_modules
        echo -e "${GREEN}✅ node_modules eliminado${NC}"
    fi
fi

echo ""
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Limpieza completada${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""
echo "Nota: No se eliminó .env ni templates"
echo ""
