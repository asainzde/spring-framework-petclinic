#!/usr/bin/env bash
# =============================================================================
# Validation script: SonarQube Static Analysis
# =============================================================================
# TEMPLATE — replace the TODO sections with your project's actual values.
#
# Contract (do not change exit codes — validation/validator depends on them):
#   exit 0 — no BLOCKER/CRITICAL issues found
#   exit 1 — BLOCKER/CRITICAL issues found (fixable)
#   exit 2 — environment error (missing token/URL, server unreachable, analysis failure)
#   exit 3 — blocked / needs human (unrecoverable state)
#
# Required env vars: SONARQUBE_TOKEN, SONARQUBE_URL
# Output: full analysis output + JSON issue list (captured by validation/validator)
# =============================================================================
set -uo pipefail

# ── Environment checks ────────────────────────────────────────────────────────

if [ -z "${SONARQUBE_TOKEN:-}" ]; then
  echo "ERROR: SONARQUBE_TOKEN is not set" >&2
  exit 2
fi

if [ -z "${SONARQUBE_URL:-}" ]; then
  echo "ERROR: SONARQUBE_URL is not set" >&2
  exit 2
fi

if ! command -v curl &>/dev/null; then
  echo "ERROR: curl not found in PATH" >&2
  exit 2
fi

# TODO: Replace with the check appropriate for your build tool.
# Examples:
#   Maven:  [ ! -f "./mvnw" ]
#   Gradle: [ ! -f "./gradlew" ]
if [ ! -f "./mvnw" ] && [ ! -f "./gradlew" ]; then
  echo "ERROR: No build wrapper (./mvnw or ./gradlew) found in working directory" >&2
  echo "TODO: Update this check in validate.sh for your project's build tool." >&2
  exit 2
fi

echo "=== Checking SonarQube server reachability ==="
if ! curl -sf -o /dev/null -H "Authorization: Bearer $SONARQUBE_TOKEN" "$SONARQUBE_URL/api/system/status"; then
  echo "ERROR: SonarQube server unreachable at $SONARQUBE_URL" >&2
  exit 2
fi
echo "Server reachable: OK"
echo ""

# ── Run SonarQube analysis ────────────────────────────────────────────────────
# TODO: Replace with your project's SonarQube analysis command.
# Examples:
#   Maven:  ./mvnw sonar:sonar -Dsonar.token="$SONARQUBE_TOKEN" -Dsonar.host.url="$SONARQUBE_URL"
#   Gradle: ./gradlew sonarqube -Dsonar.token="$SONARQUBE_TOKEN" -Dsonar.host.url="$SONARQUBE_URL"

echo "=== Running SonarQube analysis ==="
echo "Command: TODO_YOUR_SONAR_COMMAND"
echo ""

set +e
# TODO: Replace this line with your actual analysis command:
# ./mvnw sonar:sonar \
#   -Dsonar.token="$SONARQUBE_TOKEN" \
#   -Dsonar.host.url="$SONARQUBE_URL" \
#   2>&1
echo "ERROR: sonar.sh has not been configured for this project." >&2
echo "Edit .ai-native-config/agents-config/validation/validator/sonar/validate.sh and replace the TODO sections." >&2
MAVEN_EXIT=2
set -e

echo ""
if [ "$MAVEN_EXIT" -ne 0 ]; then
  echo "=== SonarQube Maven analysis FAILED (exit $MAVEN_EXIT) ==="
  exit 2
fi

echo "=== Maven analysis complete ==="
echo ""

# ── Query all open BLOCKER/CRITICAL issues ────────────────────────────────────
#
# TODO: Replace YOUR_PROJECT_KEY with your SonarQube project key (componentKeys value).
# You can find it in SonarQube under Project Settings > General.
#
# NOTE on inNewCodePeriod: set to true if your project has a reliable new code period
# baseline configured in SonarQube. If not (e.g., no prior version exists), use
# resolved=false without inNewCodePeriod to avoid silently passing when the baseline
# is missing.

SONAR_PROJECT_KEY="YOUR_PROJECT_KEY"  # TODO: replace with your actual project key

echo "=== Querying all open BLOCKER/CRITICAL issues ==="

set +e
RESPONSE=$(curl -sf \
  -H "Authorization: Bearer $SONARQUBE_TOKEN" \
  "$SONARQUBE_URL/api/issues/search?componentKeys=${SONAR_PROJECT_KEY}&resolved=false&severities=BLOCKER,CRITICAL&ps=500&p=1")
CURL_EXIT=$?
set -e

if [ "$CURL_EXIT" -ne 0 ]; then
  echo "ERROR: Failed to query SonarQube issues API (curl exit $CURL_EXIT)" >&2
  exit 2
fi

# Parse total issue count (requires python3 or jq)
if command -v python3 &>/dev/null; then
  ISSUE_COUNT=$(echo "$RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('total', 0))" 2>/dev/null || echo "parse_error")
elif command -v jq &>/dev/null; then
  ISSUE_COUNT=$(echo "$RESPONSE" | jq -r '.total // 0')
else
  echo "ERROR: Neither python3 nor jq available to parse JSON response" >&2
  exit 2
fi

if [ "$ISSUE_COUNT" = "parse_error" ]; then
  echo "ERROR: Could not parse SonarQube API response" >&2
  echo "Raw response:"
  echo "$RESPONSE"
  exit 2
fi

echo "Open BLOCKER/CRITICAL issues found: $ISSUE_COUNT"
echo ""
echo "=== Full issue list (JSON) ==="
echo "$RESPONSE"
echo ""

# ── Evaluate result ───────────────────────────────────────────────────────────

if [ "$ISSUE_COUNT" -eq 0 ]; then
  echo "=== SonarQube PASSED — no open BLOCKER/CRITICAL issues ==="
  exit 0
else
  echo "=== SonarQube FAILED — $ISSUE_COUNT open BLOCKER/CRITICAL issue(s) found ==="
  exit 1
fi
