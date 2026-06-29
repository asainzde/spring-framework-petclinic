# Fixer Context — E2E Tests

## Fix Strategies

- **Assertion failures** (`expect(locator).toHaveText / toBeVisible / toBeEnabled`):
  Read the failing test to understand what it expects. Fix the *application code*:
  - Controller: `src/main/java/org/springframework/samples/petclinic/web/`
  - JSP view: `src/main/webapp/WEB-INF/jsp/`
  Do not weaken assertions — fix the app to match them.

- **Element not found / locator timeout on specific tests**:
  The test is interacting with an element that is missing or has changed in a JSP.
  Check `src/main/webapp/WEB-INF/jsp/<page>.jsp` for the expected element.
  Fix the JSP or controller to restore the expected element.

- **Wrong URL / redirect failures**:
  Check the `@RequestMapping` / `@GetMapping` / `@PostMapping` on the relevant controller
  in `src/main/java/.../web/<Feature>Controller.java`. Verify the route matches what the test navigates to.
  Common controller → route mappings:
  - `OwnerController` → `/owners/**`
  - `PetController` → `/owners/{id}/pets/**`
  - `VisitController` → `/owners/{id}/pets/{petId}/visits/**`
  - `VetController` → `/vets/**`

- **Form submission failures** (unexpected redirect or error after submit):
  Check the controller's `@PostMapping` method, the model attribute binding, and the JSP form action.
  Verify form field `name` attributes match the model class property names.

- **404 errors**:
  The route is not mapped. Add or fix the `@RequestMapping` / `@GetMapping` in the controller.

- **Data validation errors appearing unexpectedly**:
  Check `PetValidator` in `web/` and the `@NotBlank` / `@Digits` annotations on the model class.
  Ensure sample data used in the test meets the validation constraints.

## Compile / Sanity Check Command

```bash
./mvnw compile -q
```

## Constraints

- Do NOT modify `e2e/*.spec.ts` test files — fix the application code to match the tests
- Do NOT add Spring Boot annotations or remove XML configuration
- Do NOT change `pom.xml` without strong justification
- Do NOT modify JSP tag files in `src/main/webapp/WEB-INF/tags/` unless the failure is specifically in a shared tag component

## Project-Specific Notes

- Controllers: `src/main/java/org/springframework/samples/petclinic/web/`
- JSP views: `src/main/webapp/WEB-INF/jsp/`
- JSP tag files: `src/main/webapp/WEB-INF/tags/`
- Static resources (CSS, JS, images): `src/main/webapp/resources/`
- E2E spec files: `e2e/*.spec.ts`
- App runs at `http://localhost:8080`
- Framework: Spring MVC 7.x (NOT Spring Boot) — no `@SpringBootApplication`
- Database: H2 in-memory, auto-seeded with sample data at startup — no DB setup needed
- CSS is generated from SCSS — do NOT edit `petclinic.css` directly; edit `petclinic.scss` and run `./mvnw generate-resources -P css`
