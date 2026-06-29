# Validator Context — SonarQube Static Analysis (Runner)

## Environment Requirements

- `SONARQUBE_TOKEN` env var must be set and non-empty (SonarCloud token)
- `SONARQUBE_URL` env var must be set to `https://sonarcloud.io`
- Maven wrapper present and executable (`./mvnw` at project root)
- Java 17+ available
- SonarCloud reachable at `https://sonarcloud.io`

## Script

`.ai-native-config/agents-config/validation/validator/sonar/validate.sh` — execute as a black box.

## Passing Result

Exit code 0. No open BLOCKER or CRITICAL issues in new code (`inNewCodePeriod=true`).

## Failure Classification

| Pattern | Condition | Fixable |
|---|---|---|
| Open BLOCKER or CRITICAL issues found in new code | `test_failures` | yes |
| `SONARQUBE_TOKEN` missing or empty | `env_error` | no |
| `SONARQUBE_URL` missing, empty, or unreachable | `env_error` | no |
| Maven analysis command exits non-zero | `env_error` | no |
| Network connectivity failure to SonarCloud | `env_error` | no |

## Project-Specific Notes

- Project key: `spring-petclinic_spring-framework-petclinic`
- Organization: `spring-petclinic`
- Analysis command: `./mvnw -B verify sonar:sonar -Dmaven.test.skip=true -Dsonar.projectKey=spring-petclinic_spring-framework-petclinic -Dsonar.organization=spring-petclinic`
- Language: Java 17
- JaCoCo coverage report: `target/site/jacoco/jacoco.xml` (generated during `verify`)
- Focus on new-code issues only (`inNewCodePeriod=true`) — ignore legacy issues
