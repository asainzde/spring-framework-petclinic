#!/bin/sh
# =============================================================================
# validate.sh — Unit Test runner for spring-framework-petclinic
# =============================================================================
# Exit codes:
#   0 — all tests passed (BUILD SUCCESS)
#   1 — fixable failures (test failures or compilation errors)
#   2 — environment error (missing tool, unreachable dependency, etc.)
#   3 — unrecoverable crash (OOM, JVM crash)
# =============================================================================

set -e

# --- Environment checks (exit 2 for missing requirements) ---

if ! command -v java >/dev/null 2>&1; then
  echo "ERROR: java is not installed or not in PATH" >&2
  exit 2
fi

if [ ! -f "./mvnw" ]; then
  echo "ERROR: Maven wrapper ./mvnw not found. Run from the project root." >&2
  exit 2
fi

if [ ! -x "./mvnw" ]; then
  chmod +x ./mvnw
fi

# --- Run tests ---

./mvnw test 2>&1
RESULT=$?

if [ "$RESULT" = "0" ]; then
  exit 0
elif [ "$RESULT" = "137" ]; then
  echo "ERROR: Process killed (likely OOM or JVM crash)" >&2
  exit 3
else
  # Non-zero exit from Maven: test failures or compilation errors — fixable
  exit 1
fi
