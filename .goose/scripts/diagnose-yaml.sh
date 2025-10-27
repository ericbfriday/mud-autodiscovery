#!/usr/bin/env bash

set -e

echo "=== YAML Diagnostics ==="
echo ""

# Check yq installation
if ! command -v yq &> /dev/null; then
    echo "✗ yq not found - install with: brew install yq"
    exit 1
fi

echo "✓ yq found: $(which yq)"
yq_version=$(yq --version 2>&1)
echo "  Version: $yq_version"
echo ""

# Test simple recipe first
echo "Testing simplified recipe..."
if yq eval '.' .goose/recipes/00-test-harness-simple.yaml > /dev/null 2>&1; then
    echo "✓ Simple recipe is valid YAML"
else
    echo "✗ Simple recipe has YAML errors:"
    yq eval '.' .goose/recipes/00-test-harness-simple.yaml 2>&1 | head -20
    exit 1
fi

echo ""
echo "Testing full recipe..."
if yq eval '.' .goose/recipes/00-test-harness.yaml > /dev/null 2>&1; then
    echo "✓ Full recipe is valid YAML"
    echo ""
    echo "Extracting key fields..."
    echo "  Name: $(yq eval '.name' .goose/recipes/00-test-harness.yaml)"
    echo "  Steps: $(yq eval '.steps | length' .goose/recipes/00-test-harness.yaml)"
else
    echo "✗ Full recipe has YAML errors"
    echo ""
    echo "Attempting to parse and show error:"
    yq eval '.' .goose/recipes/00-test-harness.yaml 2>&1 | head -30
    exit 1
fi

echo ""
echo "=== All tests passed! ==="
