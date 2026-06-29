#!/bin/sh
# =============================================================================
# validate.sh — E2E Test runner for spring-framework-petclinic
# =============================================================================
# Exit codes:
#   0 — all Playwright tests passed
#   1 — test failures (fixable: assertion errors, locator timeouts on specific tests)
#   2 — environment error (missing tools, app failed to start, npm install failure)
#   3 — browser crash / OOM
#
# Required env vars:
#   APP_START_COMMAND — command to start the application (set before running this script)
#                       default for this project: ./mvnw jetty:run-war -DskipTests
#
# Optional env vars:
#   PORT      — port to poll for readiness (default: 8080)
#   E2E_DIR   — directory containing e2e tests (default: e2e)
# =============================================================================

set -e

PORT="${PORT:-8080}"
E2E_DIR="${E2E_DIR:-e2e}"
APP_PID=""

# Cleanup function — kill app server on exit
cleanup() {
  if [ -n "$APP_PID" ] && kill -0 "$APP_PID" 2>/dev/null; then
    echo "Stopping application server (PID: ${APP_PID})..." >&2
    kill "$APP_PID" 2>/dev/null || true
    sleep 2
    kill -9 "$APP_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT INT TERM

# --- Environment checks (exit 2 for missing requirements) ---

if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: node is not installed or not in PATH" >&2
  exit 2
fi

if ! command -v npx >/dev/null 2>&1; then
  echo "ERROR: npx is not installed or not in PATH" >&2
  exit 2
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "ERROR: curl is not installed or not in PATH" >&2
  exit 2
fi

if ! command -v java >/dev/null 2>&1; then
  echo "ERROR: java is not installed or not in PATH" >&2
  exit 2
fi

if [ ! -f "./mvnw" ]; then
  echo "ERROR: Maven wrapper ./mvnw not found. Run from the project root." >&2
  exit 2
fi

if [ ! -d "${E2E_DIR}" ]; then
  echo "ERROR: e2e test directory '${E2E_DIR}' not found. Are there any e2e specs?" >&2
  exit 2
fi

if [ ! -f "${E2E_DIR}/package.json" ]; then
  echo "ERROR: package.json not found in ${E2E_DIR}/" >&2
  exit 2
fi

# --- Install Node dependencies ---

echo "Installing Node.js dependencies..."
npm install --prefix "${E2E_DIR}" 2>&1
if [ $? != 0 ]; then
  echo "ERROR: npm install failed" >&2
  exit 2
fi

# --- Install Playwright browser ---

echo "Installing Playwright chromium browser..."
npx --prefix "${E2E_DIR}" playwright install chromium 2>&1
if [ $? != 0 ]; then
  echo "ERROR: Playwright browser installation failed" >&2
  exit 2
fi

# --- Start application server ---

if [ -z "${APP_START_COMMAND}" ]; then
  APP_START_COMMAND='./mvnw jetty:run-war -DskipTests'
  echo "WARNING: APP_START_COMMAND not set. Using default: ${APP_START_COMMAND}" >&2
fi

echo "Starting application server..."
PORT="${PORT}" bash .ai-native-config/scripts/launch-app.sh &
LAUNCHER_PID=$!

# Wait for launcher to signal readiness
wait "$LAUNCHER_PID"
LAUNCHER_EXIT=$?

if [ "$LAUNCHER_EXIT" != "0" ]; then
  echo "ERROR: Application server failed to start (launch-app.sh exited ${LAUNCHER_EXIT})" >&2
  exit 2
fi

# Capture the app PID running on the port (for cleanup)
APP_PID=$(lsof -nP -tiTCP:"${PORT}" -sTCP:LISTEN 2>/dev/null | head -1 || true)

echo "Application server started on port ${PORT}"

# --- Run Playwright tests ---

echo "Running Playwright e2e tests..."
npx --prefix "${E2E_DIR}" playwright test 2>&1
PLAYWRIGHT_EXIT=$?

if [ "$PLAYWRIGHT_EXIT" = "0" ]; then
  echo "All e2e tests passed."
  exit 0
elif [ "$PLAYWRIGHT_EXIT" = "3" ]; then
  echo "ERROR: Browser crash or OOM during Playwright execution" >&2
  exit 3
else
  # Non-zero: test failures (fixable)
  exit 1
fi
