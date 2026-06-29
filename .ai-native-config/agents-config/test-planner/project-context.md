# Test Planner Context — spring-framework-petclinic

## Application Type

Spring Framework MVC web application (JSP-based). All user-facing features are HTML pages rendered server-side via JSP. No REST API with Swagger/OpenAPI — Swagger validation is **not applicable** for this project.

## Base URL and Start Command

- Base URL: `http://localhost:8080`
- Application start command (for `playwright.config.ts` `webServer`):
  ```
  APP_START_COMMAND='./mvnw jetty:run-war -DskipTests' bash .ai-native-config/scripts/launch-app.sh
  ```
- Readiness: poll `http://localhost:8080/` for HTTP 200

## Route Table

| Page | URL Pattern | Controller |
|---|---|---|
| Welcome / Home | `/` | `WelcomeController` (or static) |
| Find owners (search form) | `/owners/find` | `OwnerController` |
| Owner list (search results) | `/owners?lastName=<query>` | `OwnerController` |
| Owner detail | `/owners/{id}` | `OwnerController` |
| New owner form | `/owners/new` | `OwnerController` |
| Edit owner form | `/owners/{id}/edit` | `OwnerController` |
| New pet form | `/owners/{id}/pets/new` | `PetController` |
| Edit pet form | `/owners/{id}/pets/{petId}/edit` | `PetController` |
| New visit form | `/owners/{id}/pets/{petId}/visits/new` | `VisitController` |
| Vet list (HTML) | `/vets.html` | `VetController` |
| Error page | `/oups` | `CrashController` |

## FVAL / UVAL / DVAL / TVAL Guidance

- **FVAL**: Functional tests map to controller behavior — form submissions, search results, data persistence across page loads. All changes are visible through the browser UI.
- **UVAL**: UI validation covers page rendering, form field presence, button labels, navigation links, table/list display. All views are JSP — check rendered HTML.
- **DVAL**: Data validation is handled by `PetValidator` and Spring's `@NotBlank` / `@Digits` annotations. Test that invalid input shows the correct error messages inline in the form.
- **TVAL**: Include only if explicitly documented in requirements (accessibility, performance, etc.).

**No backend-only / Swagger FVAL pattern** — `change_scope` for this project is always `frontend` or `backend+frontend`.

## Pre-populated Sample Data (H2)

At startup the DB is seeded with:
- **10 owners**: Betty Davis, Eduardo Rodriquez, Harold Davis, Peter McTavish, Jean Coleman, Jeff Black, Maria Escobito, David Schroeder, Carlos Estaban, Estaban Jaime
- **6 pet types**: cat, dog, lizard, snake, bird, hamster
- **6 vets** with various specialties: James Carter (none), Helen Leary (radiology), Linda Douglas (dentistry, surgery), Rafael Ortega (surgery), Henry Stevens (radiology), Sharon Jenkins (none)
- Multiple pets and visits per owner

Use these as the baseline for realistic test scenarios (search by last name, edit existing owner, etc.).

## Test File Conventions

- E2E spec files: `e2e/<feature>.spec.ts`
  - e.g., `e2e/owners.spec.ts`, `e2e/pets.spec.ts`, `e2e/vets.spec.ts`, `e2e/visits.spec.ts`
- Use Playwright for all browser automation
- Base URL configured in `playwright.config.ts` as `http://localhost:8080`
- Database is H2 in-memory, pre-seeded — no setup/teardown needed in tests

## Environment Constraints

- No external services required — H2 in-memory DB auto-initialized at startup
- First app start takes ~30–60 s (Maven dep resolution); subsequent starts are faster
- App runs on Jetty (embedded via Maven plugin)
