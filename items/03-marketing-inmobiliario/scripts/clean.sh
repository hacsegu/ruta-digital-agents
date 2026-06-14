#!/bin/bash

echo "🧹 Limpiando archivos..."
echo ""

read -p "¿Continuar? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelado"
    exit 1
fi

rm -rf outputs/*.pdf outputs/*.png outputs/*.mp4 outputs/*.html
rm -rf logs/*.log
echo "✅ Limpieza completada"
