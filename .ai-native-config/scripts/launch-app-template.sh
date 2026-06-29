#!/bin/sh
# =============================================================================
# launch-app.sh — Non-blocking application launcher with readiness polling
# =============================================================================
# TEMPLATE — configure the APP_START_COMMAND variable below for your project.
#
# Usage:
#   PORT=8080 URL=http://localhost:8080/ bash .opencode/scripts/launch-app.sh
#
# Env vars (all optional — defaults shown):
#   APP_START_COMMAND  Command to start the application in the background.
#                      TODO: set this to your project's start command.
#                      Default: prints an error and exits 1.
#   PORT               Port to poll for readiness (default: 8080)
#   URL                URL to poll for HTTP 200 (default: http://localhost:PORT/)
#   INTERVAL           Seconds between readiness polls (default: 5)
#   MAX_TIME           Max seconds to wait for readiness (default: 300)
#   LOGFILE            Path to write app stdout+stderr (default: /tmp/launch-app.log)
#
# Contract:
#   Prints "OK" to stdout and exits 0 when the app responds HTTP 200.
#   Exits 1 if the app fails to start or does not become ready within MAX_TIME.
# =============================================================================

PORT="${PORT:-8080}"
URL="${URL:-http://localhost:${PORT}/}"
INTERVAL="${INTERVAL:-5}"
MAX_TIME="${MAX_TIME:-300}"
READY=0
LOGFILE="${LOGFILE:-/tmp/launch-app.log}"

# Truncate log file at start
: > "$LOGFILE"

log() {
  echo "$@" >&2
  echo "$@" >> "$LOGFILE"
}

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    log "ERROR: required command '$1' is not installed or not in PATH"
    exit 1
  fi
}

get_pids_on_port() {
  log "Checking processes on port ${PORT}..."

  if command -v lsof >/dev/null 2>&1; then
    lsof -nP -tiTCP:"$PORT" -sTCP:LISTEN 2>/dev/null || true
    return 0
  fi

  if command -v fuser >/dev/null 2>&1; then
    fuser "${PORT}/tcp" 2>/dev/null || true
    return 0
  fi

  # Git Bash on Windows
  if command -v netstat >/dev/null 2>&1; then
    netstat -ano -p tcp 2>/dev/null | awk -v port=":$PORT" '$1 == "TCP" && $2 ~ port "$" && $4 == "LISTENING" { print $5 }' | sort -u
    return 0
  fi

  log "ERROR: could not determine processes on port ${PORT} — install lsof, fuser, or netstat"
  exit 1
}

kill_processes_on_port() {
  log "Calling get_pids_on_port..."
  PIDS="$(get_pids_on_port)"

  if [ -z "$PIDS" ]; then
    log "Port ${PORT} is free"
    return 0
  fi

  log "WARNING: stopping process(es) listening on port ${PORT}: ${PIDS}"
  
  # Git Bash on Windows kill
  if command -v taskkill >/dev/null 2>&1; then
    echo "$PIDS" | while read -r pid; do [ -n "$pid" ] || continue; taskkill //PID "$pid" >/dev/null 2>&1 || true; done
  else
    kill $PIDS 2>/dev/null || true
  fi

  i=0
  while [ "$i" -lt 10 ]; do
    sleep 1
    PIDS="$(get_pids_on_port)"

    if [ -z "$PIDS" ]; then
      log "Port ${PORT} released"
      return 0
    fi

    i=$((i + 1))
  done

  log "Force killing process(es) on port ${PORT}: ${PIDS}"
  
  # Git Bash on Windows force kill
  if command -v taskkill >/dev/null 2>&1; then
    echo "$PIDS" | while read -r pid; do [ -n "$pid" ] || continue; taskkill //PID "$pid" //F >/dev/null 2>&1 || true; done
  else
    kill -9 $PIDS 2>/dev/null || true
  fi

  sleep 1
  PIDS="$(get_pids_on_port)"

  if [ -n "$PIDS" ]; then
    log "ERROR: could not release port ${PORT}. Still used by: ${PIDS}"
    exit 1
  fi

  log "Port ${PORT} released"
}

cleanup_before_ready() {
  if [ "${READY:-0}" != "1" ] &&
     [ -n "${APP_PID:-}" ] &&
     kill -0 "$APP_PID" 2>/dev/null; then
    log "Stopping app before it became ready..."
    kill "$APP_PID" 2>/dev/null || true
  fi
}

trap cleanup_before_ready EXIT
trap 'cleanup_before_ready; exit 130' INT
trap 'cleanup_before_ready; exit 143' TERM

require_command curl

if [ -z "${APP_START_COMMAND}" ]; then
  log "ERROR: APP_START_COMMAND is not set."
  log "Set it via the environment variable or edit .opencode/scripts/launch-app.sh."
  log "Example: APP_START_COMMAND='./mvnw jetty:run-war -DskipTests' bash .opencode/scripts/launch-app.sh"
  exit 1
fi

kill_processes_on_port

log "Starting app... (logs: ${LOGFILE})"
eval "$APP_START_COMMAND" >> "$LOGFILE" 2>&1 &

APP_PID=$!

log "App PID: ${APP_PID}"

elapsed=0

while [ "$elapsed" -lt "$MAX_TIME" ]; do
  if ! kill -0 "$APP_PID" 2>/dev/null; then
    log "ERROR: Application process stopped before becoming ready"
    exit 1
  fi

  HTTP_CODE="$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)"

  if [ "$HTTP_CODE" = "200" ]; then
    READY=1
    echo "OK"
    log "App started successfully at ${URL}"
    log "Console released. App keeps running in background with PID ${APP_PID}"
    exit 0
  fi

  log "Waiting... (${elapsed}s elapsed). HTTP status: ${HTTP_CODE}"

  sleep "$INTERVAL"
  elapsed=$((elapsed + INTERVAL))
done

log "ERROR: App did not start within ${MAX_TIME} seconds"
exit 1
