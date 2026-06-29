# Validator Context — E2E Tests (Runner)
#
# TODO: Fill in the project-specific sections below before using this step.
# This file is read by validation/validator at startup to understand how to run and
# classify the e2e test script for your project.

## Environment Requirements

- Node.js available — verify with: `node --version`
- `npx` available — verify with: `npx --version`
- `curl` available — verify with: `curl --version` (required by launch-app.sh for readiness polling)
# TODO: Add any additional runtime requirements for your application server.
# Examples:
# - Java 17+ available — verify with: `java -version`
# - Python 3.11+ available — verify with: `python3 --version`
# - Build tool wrapper present — verify with: `[ -f ./mvnw ]` or `[ -f ./gradlew ]`

The script is self-contained: it installs Node dependencies, installs the Playwright browser
binary, starts the application server via `launch-app.sh`, runs the tests, and stops the
server on exit. No manual setup is required before invoking it.

Before running, ensure `APP_START_COMMAND` is set in the environment (or configured as the
default in `e2e-tests.sh`). This is the command `launch-app.sh` uses to start your application.

## Script

`.ai-native-config/agents-config/validation/validator/e2e-tests/validate.sh` — fully self-contained runner. Execute it as a
black box; do not read it or replicate its steps manually.

## Passing Result

Exit code 0. Playwright output contains no failed tests (0 failed).

## Failure Classification

| Pattern in output / exit code | Condition | Fixable |
|---|---|---|
| Exit 1 + `N failed` in Playwright summary | `test_failures` | yes |
| Exit 1 + `Error: page.goto` / `net::ERR_CONNECTION_REFUSED` | `env_error` | no — server failed to start |
| Exit 1 + `browserType.launch` / `Executable doesn't exist` | `env_error` | no — browser install failed |
| Exit 2 + `node not found` / `npx not found` / `curl not found` | `env_error` | no |
| Exit 2 + `Application server failed to start` | `env_error` | no — check `/tmp/launch-app.log` |
| Exit 2 + `npm install` failure | `env_error` | no — network or registry issue |
| Exit 2 + `package.json not found` | `env_error` | no — E2E_DIR misconfigured |
| Exit 2 (any other env check failed) | `env_error` | no |
| Exit 3 (browser crash / OOM) | `blocked_needs_human` | no |
| Exit 127 (`npx` or `node` not found) | `env_error` | no |
| `Timeout` errors on all tests | `env_error` | no — likely server not reachable |
| Assertion errors on specific tests | `test_failures` | yes |
| Missing element / locator timeout on specific tests | `test_failures` | yes |

## Project-Specific Notes

# TODO: Add any notes the fixer agent will need to understand this project's e2e setup.
# Examples:
# - APP_START_COMMAND value used for this project (e.g., './mvnw jetty:run-war -DskipTests')
# - PORT the application listens on (if not 8080)
# - Where Playwright config lives and what baseURL it uses
# - Where test files live and their naming pattern
# - Where test reports and failure screenshots/traces are written
# - Any known quirks (e.g., data resets on restart, seed data requirements)
