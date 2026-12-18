#!/bin/bash

set -e

SCRIPT="week-09/ci/file-check.sh"

TEST_DIR=$(mktemp -d)
trap 'rm -rf "$TEST_DIR"' EXIT

touch "$TEST_DIR/existing.txt"

echo "Test 1: Existing file"

bash "$SCRIPT" "$TEST_DIR/existing.txt"

echo "Test 2: Missing file"

STATUS=0
bash "$SCRIPT" "$TEST_DIR/missing.txt" || STATUS=$?

if [ "$STATUS" -ne 1 ]; then
    echo "Test failed: Expected exit code 1"
    exit 1
fi

echo "Test 3: Missing argument"

STATUS=0
bash "$SCRIPT" || STATUS=$?

if [ "$STATUS" -ne 2 ]; then
    echo "Test failed: Expected exit code 2"
    exit 1
fi

echo "All tests passed"
