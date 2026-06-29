#!/usr/bin/env bash
# =============================================================================
# Validation script: Unit Tests
# =============================================================================
# TEMPLATE — replace the TODO sections with your project's actual commands.
#
# Contract (do not change exit codes — validation/validator depends on them):
#   exit 0 — all tests passed
#   exit 1 — test or compilation failures (fixable)
#   exit 2 — environment error (missing tools, network, etc.) — not fixable
#   exit 3 — blocked / needs human (OOM, JVM crash, unrecoverable state)
#
# Output: full stdout+stderr of the test run (captured by validation/validator)
# =============================================================================
set -uo pipefail

# ── Environment checks ────────────────────────────────────────────────────────
# TODO: Add checks for the tools your test command requires.
# Examples:

# Java / Maven:
# if ! command -v java &>/dev/null; then
#   echo "ERROR: java not found in PATH" >&2
#   exit 2
# fi
# if [ ! -f "./mvnw" ]; then
#   echo "ERROR: Maven wrapper (./mvnw) not found in working directory" >&2
#   exit 2
# fi

# Node.js / npm:
# if ! command -v node &>/dev/null; then
#   echo "ERROR: node not found in PATH" >&2
#   exit 2
# fi

# Python:
# if ! command -v python3 &>/dev/null; then
#   echo "ERROR: python3 not found in PATH" >&2
#   exit 2
# fi

# ── Run tests ─────────────────────────────────────────────────────────────────
# TODO: Replace the command below with your project's test command.
# Examples:
#   ./mvnw test
#   npm test
#   pytest
#   go test ./...
#   dotnet test

echo "=== Running unit tests ==="
echo "Command: TODO_YOUR_TEST_COMMAND"
echo ""

set +e
# TODO: Replace this line with your actual test command:
# ./mvnw test 2>&1
# npm test 2>&1
# pytest 2>&1
echo "ERROR: unit-tests.sh has not been configured for this project." >&2
echo "Edit .ai-native-config/agents-config/validation/validator/unit-tests/validate.sh and replace the TODO sections." >&2
EXIT_CODE=2
set -e

echo ""
if [ "$EXIT_CODE" -eq 0 ]; then
  echo "=== Unit tests PASSED (exit 0) ==="
  exit 0
else
  # Distinguish OOM / JVM crash (exit 137 = OOM kill, exit 134 = SIGABRT)
  if [ "$EXIT_CODE" -eq 137 ] || [ "$EXIT_CODE" -eq 134 ]; then
    echo "=== Unit tests BLOCKED — crash or OOM (exit $EXIT_CODE) ==="
    exit 3
  fi
  echo "=== Unit tests FAILED (exit $EXIT_CODE) ==="
  exit 1
fi
