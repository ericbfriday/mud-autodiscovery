#!/usr/bin/env bash

set -e

BLUE='\033[0;34m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Goose Recipe System - Test & Fix${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Step 1: Check prerequisites
echo -e "${YELLOW}Step 1: Checking prerequisites...${NC}"

if ! command -v yq &> /dev/null; then
    echo -e "${RED}✗ yq not found${NC}"
    echo "Install with: brew install yq"
    exit 1
fi

echo -e "${GREEN}✓ yq found: $(which yq)${NC}"
yq_version=$(yq --version 2>&1)
echo "  Version: $yq_version"

# Check if it's the correct yq (mikefarah's yq, not Python yq)
if echo "$yq_version" | grep -q "mikefarah"; then
    echo -e "${GREEN}✓ Correct yq version (mikefarah)${NC}"
elif echo "$yq_version" | grep -q "https://github.com/mikefarah"; then
    echo -e "${GREEN}✓ Correct yq version${NC}"
else
    echo -e "${YELLOW}⚠ Warning: May be wrong yq version${NC}"
    echo "  Expected: mikefarah's yq v4.x"
    echo "  Install with: brew install yq"
fi

echo ""

# Step 2: Make scripts executable
echo -e "${YELLOW}Step 2: Making scripts executable...${NC}"
chmod +x .goose/run-recipes.sh 2>/dev/null || true
chmod +x .goose/test-all-recipes.sh 2>/dev/null || true
chmod +x diagnose-yaml.sh 2>/dev/null || true
echo -e "${GREEN}✓ Scripts are executable${NC}"
echo ""

# Step 3: Test YAML validation
echo -e "${YELLOW}Step 3: Testing YAML validation...${NC}"

test_yaml_file() {
    local file=$1
    local name=$(basename "$file" .yaml)

    if yq eval '.' "$file" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ $name: Valid YAML${NC}"
        return 0
    else
        echo -e "${RED}✗ $name: Invalid YAML${NC}"
        echo "  Error details:"
        yq eval '.' "$file" 2>&1 | head -5 | sed 's/^/    /'
        return 1
    fi
}

# Test simplified recipe
if [ -f ".goose/recipes/00-test-harness-simple.yaml" ]; then
    test_yaml_file ".goose/recipes/00-test-harness-simple.yaml"
fi

# Test fixed recipe
if [ -f ".goose/recipes/00-test-harness-fixed.yaml" ]; then
    test_yaml_file ".goose/recipes/00-test-harness-fixed.yaml"
fi

# Test original recipe
if [ -f ".goose/recipes/00-test-harness.yaml" ]; then
    test_yaml_file ".goose/recipes/00-test-harness.yaml"
fi

echo ""

# Step 4: Test recipe execution
echo -e "${YELLOW}Step 4: Testing recipe execution...${NC}"

test_recipe() {
    local recipe_name=$1
    echo "  Testing: $recipe_name"

    if ./.goose/run-recipes.sh run "$recipe_name" > /dev/null 2>&1; then
        echo -e "${GREEN}  ✓ $recipe_name executed successfully${NC}"
        return 0
    else
        echo -e "${RED}  ✗ $recipe_name failed${NC}"
        echo "    Run manually to see errors:"
        echo "    ./.goose/run-recipes.sh run $recipe_name"
        return 1
    fi
}

# Try fixed version first
if [ -f ".goose/recipes/00-test-harness-fixed.yaml" ]; then
    if test_recipe "00-test-harness-fixed"; then
        echo -e "${GREEN}✓ Fixed recipe works!${NC}"
    fi
fi

echo ""

# Step 5: Check outputs
echo -e "${YELLOW}Step 5: Checking outputs...${NC}"

check_dir() {
    local dir=$1
    if [ -d "$dir" ]; then
        count=$(find "$dir" -type f 2>/dev/null | wc -l | tr -d ' ')
        echo -e "${GREEN}✓ $dir exists ($count files)${NC}"
    else
        echo -e "${YELLOW}⚠ $dir not found${NC}"
    fi
}

check_dir "claudedocs/plans"
check_dir "claudedocs/research"
check_dir "claudedocs/architecture"
check_dir "test-logs"

echo ""

# Step 6: Summary and next steps
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Summary${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo "If all tests passed, you can now:"
echo ""
echo "1. Run individual recipes:"
echo "   ./.goose/run-recipes.sh run 00-test-harness-fixed"
echo "   ./.goose/run-recipes.sh run 01-daily-discovery"
echo ""
echo "2. Run all tests:"
echo "   ./.goose/test-all-recipes.sh"
echo ""
echo "3. View outputs:"
echo "   ls -R claudedocs/"
echo "   ls -R test-logs/"
echo ""
echo "4. Configure API keys (optional):"
echo "   Edit .env.local and add your TAVILY_API_KEY"
echo ""
echo "5. Schedule automation (optional):"
echo "   ./.goose/run-recipes.sh schedule"
echo ""

if [ -f ".goose/logs" ]; then
    latest_log=$(ls -t .goose/logs/*.log 2>/dev/null | head -1)
    if [ -n "$latest_log" ]; then
        echo "Latest log file: $latest_log"
    fi
fi

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Test & Fix Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
