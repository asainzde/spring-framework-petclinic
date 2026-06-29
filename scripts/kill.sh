#!/usr/bin/env bash
set -euo pipefail

PORT="${1:-8080}"

pids="$(lsof -ti TCP:"$PORT" -sTCP:LISTEN || true)"

if [[ -z "$pids" ]]; then
  echo "No process listening on port $PORT"
  exit 0
fi

echo "Killing process(es) on port $PORT: $pids"
kill $pids

# Optional: force kill if still alive after 2 seconds
sleep 2
still_running="$(lsof -ti TCP:"$PORT" -sTCP:LISTEN || true)"

if [[ -n "$still_running" ]]; then
  echo "Force killing process(es): $still_running"
  kill -9 $still_running
fi

echo "Done"