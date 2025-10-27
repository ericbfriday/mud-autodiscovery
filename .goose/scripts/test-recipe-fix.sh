#!/bin/bash

echo "=== Testing Recipe Fix ==="
echo ""

echo "Step 1: Testing yq extraction of first step script..."
script_content=$(yq eval ".steps[0].script" .goose/recipes/00-test-harness.yaml)
echo "✓ Script extracted successfully"
echo ""

echo "Step 2: Testing yq extraction of step name..."
step_name=$(yq eval ".steps[0].name" .goose/recipes/00-test-harness.yaml)
echo "Step name: $step_name"
echo ""

echo "Step 3: Running test-harness recipe..."
./.goose/run-recipes.sh run 00-test-harness
exit_code=$?

if [ $exit_code -eq 0 ]; then
    echo ""
    echo "✅ TEST PASSED - Recipe executed successfully!"
else
    echo ""
    echo "❌ TEST FAILED - Recipe execution failed with code $exit_code"
    echo "Check latest log:"
    ls -t .goose/logs/00-test-harness-*.log | head -1 | xargs tail -20
fi

exit $exit_code
