#!/bin/bash
set -e

# If TEST_DIR isn't set, default to current directory
TEST_DIR=${TEST_DIR:-/app}

# Debug info
echo "Running health check from $TEST_DIR"

# Run setup script if it exists
if [[ -f "$TEST_DIR/setup-uv-pytest.sh" ]]; then
  echo "Running setup..."
  source "$TEST_DIR/setup-uv-pytest.sh"
fi

# Run test script
if [[ -f "$TEST_DIR/run-uv-pytest.sh" ]]; then
  echo "Running test..."
  bash "$TEST_DIR/run-uv-pytest.sh"
else
  echo "Error: run-uv-pytest.sh not found in $TEST_DIR"
  exit 1
fi
