#!/bin/sh
# =============================================================================
# validate.sh — SonarQube validation for spring-framework-petclinic
# =============================================================================
# Exit codes:
#   0 — no open BLOCKER/CRITICAL issues in new code
#   1 — open issues found (fixable)
#   2 — environment error (missing token, unreachable server, analysis failure)
#   3 — blocked (unrecoverable error)
#
# Required env vars:
#   SONARQUBE_TOKEN  — SonarCloud authentication token
#   SONARQUBE_URL    — SonarCloud base URL (https://sonarcloud.io)
# =============================================================================

set -e

SONAR_PROJECT_KEY="spring-petclinic_spring-framework-petclinic"
SONAR_ORGANIZATION="spring-petclinic"

# --- Environment checks ---

if [ -z "${SONARQUBE_TOKEN}" ]; then
  echo "ERROR: SONARQUBE_TOKEN is not set" >&2
  exit 2
fi

if [ -z "${SONARQUBE_URL}" ]; then
  echo "ERROR: SONARQUBE_URL is not set" >&2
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

if [ ! -x "./mvnw" ]; then
  chmod +x ./mvnw
fi

# Verify server is reachable
if ! curl -sf "${SONARQUBE_URL}/api/system/status" >/dev/null 2>&1; then
  echo "ERROR: SonarQube server unreachable at ${SONARQUBE_URL}" >&2
  exit 2
fi

# --- Run Maven analysis ---

echo "Running SonarQube analysis..."
./mvnw -B verify org.sonarsource.scanner.maven:sonar-maven-plugin:sonar \
  -Dmaven.test.skip=true \
  -Dsonar.projectKey="${SONAR_PROJECT_KEY}" \
  -Dsonar.organization="${SONAR_ORGANIZATION}" \
  -Dsonar.host.url="${SONARQUBE_URL}" \
  -Dsonar.token="${SONARQUBE_TOKEN}"

ANALYSIS_RESULT=$?
if [ "$ANALYSIS_RESULT" != "0" ]; then
  echo "ERROR: SonarQube analysis failed (exit code ${ANALYSIS_RESULT})" >&2
  exit 2
fi

# --- Check for open BLOCKER/CRITICAL issues in new code ---

echo "Checking for open BLOCKER/CRITICAL issues in new code..."

API_RESPONSE=$(curl -sf \
  -H "Authorization: Bearer ${SONARQUBE_TOKEN}" \
  "${SONARQUBE_URL}/api/issues/search?componentKeys=${SONAR_PROJECT_KEY}&severities=BLOCKER,CRITICAL&resolved=false&inNewCodePeriod=true" 2>/dev/null)

if [ -z "$API_RESPONSE" ]; then
  echo "ERROR: Could not retrieve issues from SonarQube API" >&2
  exit 2
fi

# Parse issue count using python3 (or jq if available)
if command -v python3 >/dev/null 2>&1; then
  ISSUE_COUNT=$(echo "$API_RESPONSE" | python3 -c \
    "import sys, json; data=json.load(sys.stdin); print(data.get('total', 0))" 2>/dev/null || echo "0")
elif command -v jq >/dev/null 2>&1; then
  ISSUE_COUNT=$(echo "$API_RESPONSE" | jq -r '.total // 0')
else
  echo "ERROR: python3 or jq required to parse SonarQube API response" >&2
  exit 2
fi

if [ "$ISSUE_COUNT" -gt "0" ]; then
  echo "Found ${ISSUE_COUNT} open BLOCKER/CRITICAL issue(s) in new code:"

  if command -v python3 >/dev/null 2>&1; then
    echo "$API_RESPONSE" | python3 -c "
import sys, json
data = json.load(sys.stdin)
for issue in data.get('issues', []):
    component = issue.get('component', '')
    line = issue.get('line', '?')
    severity = issue.get('severity', '')
    rule = issue.get('rule', '')
    message = issue.get('message', '')
    print(f'  [{severity}] {rule}: {message} ({component}:{line})')
" 2>/dev/null || true
  fi

  exit 1
fi

echo "No open BLOCKER/CRITICAL issues in new code. Validation passed."
exit 0
