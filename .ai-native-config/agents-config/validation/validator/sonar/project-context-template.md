# Validator Context — SonarQube Static Analysis (Runner)
#
# TODO: Fill in the project-specific sections below before using this step.
# This file is read by validation/validator at startup to understand how to run and
# classify the SonarQube analysis script for your project.

## Environment Requirements

# TODO: Confirm or adjust these — they are standard for most SonarQube setups.
- `SONARQUBE_TOKEN` env var must be set and non-empty
- `SONARQUBE_URL` env var must be set and non-empty
- Build tool wrapper present (e.g., `./mvnw`, `gradlew`) — must be executable from the project root
- SonarQube server reachable at `$SONARQUBE_URL`

## Script

# The script path is fixed by convention:
`.ai-native-config/agents-config/validation/validator/sonar/validate.sh` — runs the SonarQube analysis and queries the API for issues. Execute it as a black box; do not read it or replicate its steps manually.

## Passing Result

# TODO: Describe what a passing run looks like.
# Example: Exit code 0. Zero open BLOCKER or CRITICAL issues found.
Exit code 0.

## Failure Classification

# TODO: Adjust the failure patterns if your project uses different severity thresholds or query logic.

| Pattern | Condition | Fixable |
|---|---|---|
| Any open BLOCKER or CRITICAL issue | `test_failures` | yes |
| `SONARQUBE_TOKEN` missing or empty | `env_error` | no |
| `SONARQUBE_URL` missing, empty, or unreachable | `env_error` | no |
| Analysis command exits non-zero | `env_error` | no |

## Project-Specific Notes

# TODO: Add any notes the fixer agent will need to understand this project's SonarQube setup.
# Examples:
# - SonarQube project key (componentKeys value used in the API query)
# - Whether inNewCodePeriod filtering is reliable for this project and why
# - Build tool and analysis command used (e.g., mvn sonar:sonar, gradle sonarqube)
# - Any known false-positive rules that should be acknowledged rather than fixed
