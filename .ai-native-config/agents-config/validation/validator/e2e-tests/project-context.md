# Validator Context — E2E Tests (Runner)

## Environment Requirements

- Node.js available (`node --version`)
- `npx` available (`npx --version`)
- `curl` available (`curl --version`)
- Java 17+ available (`java -version`)
- Maven wrapper present and executable (`./mvnw` at project root)

The validate.sh script is self-contained: installs Node deps, installs Playwright chromium,
starts the application via `launch-app.sh`, runs Playwright tests, and stops the server on exit.

`APP_START_COMMAND` must be set in the environment before running:
```bash
APP_START_COMMAND='./mvnw jetty:run-war -DskipTests'
```

## Script

`.ai-native-config/agents-config/validation/validator/e2e-tests/validate.sh` — execute as a black box.

## Passing Result

Exit code 0. Playwright output contains no failed tests (`0 failed`).

## Failure Classification

| Pattern in output / exit code | Condition | Fixable |
|---|---|---|
| Exit 1 + `N failed` in Playwright summary | `test_failures` | yes |
| Exit 1 + `expect(locator)` assertion error on specific tests | `test_failures` | yes |
| Exit 1 + `TimeoutError` on specific tests (not all) | `test_failures` | yes |
| Exit 1 + `page.goto` / `net::ERR_CONNECTION_REFUSED` | `env_error` | no |
| Exit 1 + `browserType.launch` / `Executable doesn't exist` | `env_error` | no |
| Exit 2 + `node not found` / `npx not found` / `curl not found` / `java not found` | `env_error` | no |
| Exit 2 + `Application server failed to start` | `env_error` | no |
| Exit 2 + `npm install` failure | `env_error` | no |
| Exit 2 + `package.json not found in e2e/` | `env_error` | no |
| Exit 3 (browser crash / OOM) | `blocked_needs_human` | no |
| `Timeout` errors on ALL tests (app not responding at all) | `env_error` | no |

## Project-Specific Notes

- `APP_START_COMMAND`: `./mvnw jetty:run-war -DskipTests`
- Port: `8080`
- App URL: `http://localhost:8080/`
- Playwright config: `playwright.config.ts` at project root
- E2E test files: `e2e/*.spec.ts`
- App start takes ~30–60 s on first run (Maven dep resolution); subsequent starts are faster
- Database: H2 in-memory, auto-seeded with sample data at startup — no external DB setup needed
