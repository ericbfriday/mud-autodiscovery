#!/usr/bin/env bash

echo "Testing YAML validation for 00-test-harness.yaml..."

# Test if yq can parse the file
if command -v yq &> /dev/null; then
    echo "yq found: $(which yq)"
    echo "yq version: $(yq --version)"
    echo ""
    echo "Attempting to parse YAML..."
    yq eval '.' .goose/recipes/00-test-harness.yaml
    exit_code=$?
    if [ $exit_code -eq 0 ]; then
        echo "✓ YAML is valid!"
    else
        echo "✗ YAML validation failed with exit code: $exit_code"
    fi
else
    echo "✗ yq not found"
    echo "Install with: brew install yq"
fi
