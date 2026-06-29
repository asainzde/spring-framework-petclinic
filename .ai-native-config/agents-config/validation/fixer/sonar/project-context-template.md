# Fixer Context — SonarQube Static Analysis
#
# TODO: Fill in the project-specific sections below before using this step.
# This file is read by validation/fixer at startup to understand how to fix SonarQube
# issues for your project.

## Fix Strategies

# TODO: List the SonarQube rules most likely to be violated in this project and how to fix them.
# Focus on the rules that are actually enforced (BLOCKER/CRITICAL) in your quality gate.
# Examples:

Fix all open BLOCKER/CRITICAL issues reported by the script. Fix BLOCKER issues before CRITICAL.

### TODO: Rule key — Rule name

# Describe the fix pattern for this rule in your project's language and framework.
# Example:
# ### java:S1192 — String literal duplication
# Introduce a `private static final String CONSTANT_NAME = "value"` field and replace all occurrences.

### TODO: Add more rules as needed

## Compile Check Command

# TODO: Replace with the command that verifies the project compiles after a fix.
```bash
# TODO: e.g. ./mvnw compile -q  OR  npm run build  OR  go build ./...
```

# If tests are affected by a fix (e.g., method signature changes), also run:
```bash
# TODO: e.g. ./mvnw test -q  OR  npm test  OR  pytest
```

## Constraints

# TODO: List what the fixer must NOT do in this project.
# Examples:
# - Do not suppress issues with @SuppressWarnings or //NOSONAR unless there is a documented false-positive reason
# - Do not add framework X annotations or auto-configuration
# - Do not change dependency files without strong justification

## Project-Specific Notes

# TODO: Add any facts the fixer needs to navigate this codebase correctly.
# Examples:
# - Language, framework version, and config style
# - Where source files live
# - Test file naming conventions
# - Any dependency or toolchain quirks (e.g., non-standard groupIds, custom plugins)
