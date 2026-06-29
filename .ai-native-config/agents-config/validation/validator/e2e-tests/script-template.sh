#!/usr/bin/env bash
# =============================================================================
# Validation script: End-to-End Tests (Playwright)
# =============================================================================
# Contract (do not change exit codes — validation/validator depends on them):
#   exit 0 — all e2e tests passed
#   exit 1 — test failures (fixable — broken assertions, missing elements, etc.)
#   exit 2 — environment error (missing tools, server failed to start, etc.)
#   exit 3 — blocked / needs human (browser crash, unrecoverable Playwright state)
#
# Output: full stdout+stderr of the Playwright run (captured by validation/validator)
#
# This script is self-contained:
#   - installs Node dependencies if node_modules is absent
#   - installs the Playwright browser binary (chromium) if not already installed
#   - starts the application server via launch-app.sh and waits for readiness
#   - runs all Playwright tests
#   - stops the application server on exit (pass, fail, or crash)
#
# Configuration — set these env vars (or edit the defaults below):
#   APP_START_COMMAND   Required by launch-app.sh — the command to start your app.
#                       Example: APP_START_COMMAND='./mvnw jetty:run-war -DskipTests'
#   PORT                Port the app listens on (default: 8080). Used by launch-app.sh
#                       and to find the app PID for cleanup.
#   URL                 Readiness URL polled by launch-app.sh (default: http://localhost:PORT/)
#   E2E_DIR             Directory containing package.json and Playwright tests
#                       (default: <project-root>/e2e)
# =============================================================================
set -uo pipefail

# ── Resolve project root ────────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/../../../../.." && pwd)"

# ── Configuration ─────────────────────────────────────────────────────────────
# TODO: Set APP_START_COMMAND for your project. Either export it before calling
# this script, or set a default here:
#   APP_START_COMMAND="${APP_START_COMMAND:-./mvnw jetty:run-war -DskipTests}"
APP_START_COMMAND="${APP_START_COMMAND:-}"

# TODO: Update E2E_DIR if your e2e tests live in a different directory.
E2E_DIR="${E2E_DIR:-${PROJECT_ROOT}/e2e}"

PORT="${PORT:-8080}"
APP_LOGFILE="/tmp/launch-app.log"
APP_PID_FILE="/tmp/e2e-app.pid"

# ── Environment checks ────────────────────────────────────────────────────────

if ! command -v node &>/dev/null; then
  echo "ERROR: node not found in PATH" >&2
  exit 2
fi

if ! command -v npx &>/dev/null; then
  echo "ERROR: npx not found in PATH" >&2
  exit 2
fi

if ! command -v curl &>/dev/null; then
  echo "ERROR: curl not found in PATH (required by launch-app.sh)" >&2
  exit 2
fi

if [ ! -f "${E2E_DIR}/package.json" ]; then
  echo "ERROR: package.json not found in E2E_DIR: ${E2E_DIR}" >&2
  exit 2
fi

if [ ! -f "${PROJECT_ROOT}/.ai-native-config/scripts/launch-app.sh" ]; then
  echo "ERROR: launch-app.sh not found at ${PROJECT_ROOT}/.ai-native-config/scripts/launch-app.sh" >&2
  exit 2
fi

# ── Install Node dependencies ─────────────────────────────────────────────────

echo "=== Installing Node dependencies ==="
cd "${E2E_DIR}"
npm install --prefer-offline 2>&1
echo ""

# ── Install Playwright browser ────────────────────────────────────────────────

echo "=== Installing Playwright browser (chromium) ==="
npx playwright install --with-deps chromium 2>&1
echo ""

# ── Start application server via launch-app.sh ───────────────────────────────

# Trap: find and kill the app process when this script exits (pass, fail, or crash)
cleanup() {
  if [ -f "${APP_PID_FILE}" ]; then
    APP_PID="$(cat "${APP_PID_FILE}")"
    if kill -0 "${APP_PID}" 2>/dev/null; then
      echo "" >&2
      echo "=== Stopping application server (PID ${APP_PID}) ===" >&2
      kill "${APP_PID}" 2>/dev/null || true
      sleep 2
      kill -9 "${APP_PID}" 2>/dev/null || true
    fi
    rm -f "${APP_PID_FILE}"
  fi
}
trap cleanup EXIT

echo "=== Starting application server ==="
cd "${PROJECT_ROOT}"
APP_START_COMMAND="${APP_START_COMMAND}" \
  PORT="${PORT}" \
  LOGFILE="${APP_LOGFILE}" \
  bash .ai-native-config/scripts/launch-app.sh
if [ $? -ne 0 ]; then
  echo "ERROR: Application server failed to start. Check ${APP_LOGFILE} for details." >&2
  exit 2
fi

# launch-app.sh exits 0 once the app responds HTTP 200, leaving the process
# running in the background. Find its PID by the listening port for cleanup.
sleep 1
if command -v lsof &>/dev/null; then
  APP_PID="$(lsof -nP -tiTCP:"${PORT}" -sTCP:LISTEN 2>/dev/null | head -1 || true)"
elif command -v fuser &>/dev/null; then
  APP_PID="$(fuser "${PORT}/tcp" 2>/dev/null | awk '{print $1}' || true)"
else
  APP_PID=""
fi

if [ -n "${APP_PID}" ]; then
  echo "${APP_PID}" > "${APP_PID_FILE}"
  echo "Application server running with PID ${APP_PID}" >&2
else
  echo "WARNING: could not determine app PID — server will not be stopped on exit" >&2
fi

echo ""

# ── Run e2e tests ─────────────────────────────────────────────────────────────

echo "=== Running End-to-End Tests (Playwright) ==="
echo "Command: npx playwright test"
echo ""

cd "${E2E_DIR}"

set +e
npx playwright test 2>&1
EXIT_CODE=$?
set -e

echo ""
if [ "${EXIT_CODE}" -eq 0 ]; then
  echo "=== E2E tests PASSED (exit 0) ==="
  exit 0
else
  # Browser crashes can produce exit 134 (SIGABRT) or 137 (SIGKILL/OOM)
  if [ "${EXIT_CODE}" -eq 137 ] || [ "${EXIT_CODE}" -eq 134 ]; then
    echo "=== E2E tests BLOCKED — browser crash or OOM (exit ${EXIT_CODE}) ==="
    exit 3
  fi
  echo "=== E2E tests FAILED (exit ${EXIT_CODE}) ==="
  exit 1
fi
