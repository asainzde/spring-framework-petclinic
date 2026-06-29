# Fixer Context — Unit Tests
#
# TODO: Fill in the project-specific sections below before using this step.
# This file is read by validation/fixer at startup to understand how to fix unit test
# failures for your project.

## Fix Strategies

# TODO: Describe the most common failure patterns and how to fix them.
# Keep these project-specific — the fixer will use them to choose a strategy.
# Examples:

- **Compilation errors**: fix the source file indicated in the error. Check imports,
  method signatures, and type mismatches.
- **Test assertion failures**: read the failing test class. Fix the *implementation*
  to match the assertion — do not change the test to match a broken implementation.
- **TODO: add project-specific failure patterns here** (e.g., test naming conventions,
  shared base class issues, framework-specific pitfalls).

## Compile Check Command

# TODO: Replace with the command that verifies compilation for your project.
# This is run after applying fixes to confirm nothing is broken before reporting success.
```bash
# TODO: e.g. ./mvnw compile -q  OR  npm run build  OR  go build ./...
```

## Constraints

# TODO: List what the fixer must NOT do in this project.
# Examples:
# - Do not modify test files unless the test itself is clearly wrong
# - Do not change dependency files (pom.xml, package.json) without strong justification
# - Do not add framework X annotations or dependencies
# - Do not suppress test failures with skip annotations

## Project-Specific Notes

# TODO: Add any facts the fixer needs to navigate this codebase correctly.
# Examples:
# - Where source files live (e.g., src/main/java/, src/, lib/)
# - Where test files live and their naming convention
# - Framework version and config style
# - Any dependency or toolchain quirks
