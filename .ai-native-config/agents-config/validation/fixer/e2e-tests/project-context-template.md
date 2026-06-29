# Fixer Context — E2E Tests
#
# TODO: Fill in the project-specific sections below before using this step.
# This file is read by validation/fixer at startup to understand how to fix e2e test
# failures for your project.

## Fix Strategies

# TODO: Describe the most common e2e failure patterns and how to fix them.
# Keep these project-specific — the fixer will use them to choose a strategy.
# Examples:

- **Assertion failures** (e.g., `expect(locator).toHaveText / toBeVisible`):
  Read the failing test to understand what it expects. Fix the *application code*
  to match the assertion — do not weaken the assertion to match broken behavior.

- **Element not found / locator timeout on specific tests**:
  The test is trying to interact with a UI element that is missing or has changed.
  Check the relevant view/template for the expected element. Fix the view or the
  controller/handler to restore the expected element.

- **Wrong URL / redirect failures**:
  The test navigated to a URL that returned 404 or redirected unexpectedly.
  Check the routing configuration and verify the route matches what the test expects.

- **Form submission failures**:
  The test submitted a form and the response was unexpected. Check the handler,
  form action, and model/data binding.

- **TODO: add project-specific failure patterns here**.

## Compile / Sanity Check Command

# TODO: Replace with the command that verifies the application builds correctly after a fix.
```bash
# TODO: e.g. ./mvnw compile -q  OR  npm run build  OR  go build ./...
```

# If fixes are to static/template files only and no compile step is needed, note that here.

## Constraints

# TODO: List what the fixer must NOT do in this project.
# Examples:
# - Do not modify e2e test files unless the assertion is clearly wrong
# - Do not change the Playwright/Cypress config unless the fix requires it
# - Do not add framework X dependencies or annotations

## Project-Specific Notes

# TODO: Add any facts the fixer needs to navigate this codebase correctly.
# Examples:
# - Where application source files live (controllers, views, services)
# - Where e2e test files and reports live
# - Framework version and config style
# - Any dependency or toolchain quirks
