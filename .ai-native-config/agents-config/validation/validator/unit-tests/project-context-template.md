# Validator Context — Unit Tests (Runner)
#
# TODO: Fill in the project-specific sections below before using this step.
# This file is read by validation/validator at startup to understand how to run and
# classify the unit test script for your project.

## Environment Requirements

# TODO: List the tools and conditions that must be present before the script can run.
# Examples:
# - Java 17+ available (`java -version`)
# - Maven wrapper present (`./mvnw`) — must be executable from the project root
# - Node.js 18+ available (`node --version`)
# - No external services required (in-memory DB used by default)

## Script

# The script path is fixed by convention:
`.ai-native-config/agents-config/validation/validator/unit-tests/validate.sh` — runs the project's unit test suite. Execute it as a black box; do not read it or replicate its steps manually.

## Passing Result

# TODO: Describe what a passing run looks like.
# Example: Exit code 0. Output contains `BUILD SUCCESS`.
Exit code 0.

## Failure Classification

# TODO: Fill in the failure patterns specific to your build tool and test framework.
# The three condition values are fixed: test_failures (fixable), env_error (not fixable), blocked_needs_human (not fixable).

| Pattern in output | Condition | Fixable |
|---|---|---|
| TODO: test/compilation failure pattern | `test_failures` | yes |
| TODO: missing tool / network error pattern | `env_error` | no |
| TODO: OOM / crash pattern | `blocked_needs_human` | no |

## Project-Specific Notes

# TODO: Add any notes the fixer agent will need to understand this project's test setup.
# Examples:
# - Test naming conventions (e.g., files must end in *Tests.java, not *Test.java)
# - Shared base test classes and where their logic lives
# - Non-standard test resource locations
# - Framework version and config style (e.g., Spring XML, Spring Boot, pytest, Jest)
# - Any known quirks that affect test execution or failure diagnosis
