#!/bin/bash

echo "🧪 Testing Sistema Marketing Inmobiliario..."
echo ""

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

PASS=0
FAIL=0

test_check() {
    echo -n "Testing: $1... "
    if eval "$2" > /dev/null 2>&1; then
        echo -e "${GREEN}✅${NC}"
        ((PASS++))
    else
        echo -e "${RED}❌${NC}"
        ((FAIL++))
    fi
}

test_check ".env exists" "[ -f .env ]"
test_check "FFmpeg installed" "command -v ffmpeg"
test_check "Python3 installed" "command -v python3"
test_check "Ollama running" "curl -s http://localhost:11434/api/tags"
test_check "Outputs folder" "[ -d outputs ]"
test_check "Assets folder" "[ -d assets ]"

echo ""
echo "Results: ${GREEN}$PASS passed${NC}, ${RED}$FAIL failed${NC}"
