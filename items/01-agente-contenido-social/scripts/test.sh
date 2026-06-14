#!/bin/bash

# Test script - Verifica que todo esté configurado correctamente

set -e

echo "🧪 Iniciando tests del Agente de Contenido Social..."
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

TESTS_PASSED=0
TESTS_FAILED=0

# Función para tests
test_check() {
    local name=$1
    local command=$2

    echo -n "Testing: $name... "

    if eval "$command" > /dev/null 2>&1; then
        echo -e "${GREEN}✅ PASS${NC}"
        ((TESTS_PASSED++))
    else
        echo -e "${RED}❌ FAIL${NC}"
        ((TESTS_FAILED++))
    fi
}

# Test 1: .env existe
test_check ".env file exists" "[ -f .env ]"

# Test 2: Ollama accesible
test_check "Ollama accessible" "curl -s http://localhost:11434/api/tags > /dev/null"

# Test 3: Node.js instalado
test_check "Node.js installed" "command -v node"

# Test 4: npm instalado
test_check "npm installed" "command -v npm"

# Test 5: Carpetas creadas
test_check "Logs folder exists" "[ -d logs ]"
test_check "Data folder exists" "[ -d data ]"
test_check "Outputs folder exists" "[ -d outputs ]"

# Test 6: Archivos templates
test_check "Workflow template exists" "[ -f templates/workflow-contenido-social.json ]"

echo ""
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "Test Results: ${GREEN}$TESTS_PASSED passed${NC}, ${RED}$TESTS_FAILED failed${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo ""

if [ $TESTS_FAILED -eq 0 ]; then
    echo -e "${GREEN}✅ Todos los tests pasaron${NC}"
    echo "Puedes ejecutar: ./run.sh"
    exit 0
else
    echo -e "${RED}❌ Algunos tests fallaron${NC}"
    echo "Revisa la configuración y ejecuta: ./setup.sh"
    exit 1
fi
