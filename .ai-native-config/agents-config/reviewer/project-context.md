# Reviewer Context — spring-framework-petclinic

## Build Command

```bash
./mvnw verify
```

## Application Start Command

Set `APP_START_COMMAND` and run the launch script:

```bash
APP_START_COMMAND='./mvnw jetty:run-war -DskipTests' \
  bash .ai-native-config/scripts/launch-app.sh
```

- Port: **8080**
- Health check URL: `http://localhost:8080/`
- App is ready when HTTP 200 is returned at the health check URL
- First startup takes ~30–60 s (Maven dependency resolution); subsequent starts are faster
- `-DskipTests` is required in `APP_START_COMMAND` — do not re-run tests during review

## Swagger Configuration

```
swagger_available: false
```

This is a JSP-based Spring MVC application, not a REST API. There is no Swagger/OpenAPI UI.
All validation must be performed through the HTML browser UI using Playwright.

## Application URL Structure

| Page | URL |
|---|---|
| Home / Welcome | `http://localhost:8080/` |
| Find owners (search form) | `http://localhost:8080/owners/find` |
| Owner list (search results) | `http://localhost:8080/owners?lastName=` |
| Owner detail | `http://localhost:8080/owners/{id}` |
| New owner form | `http://localhost:8080/owners/new` |
| Edit owner form | `http://localhost:8080/owners/{id}/edit` |
| New pet form | `http://localhost:8080/owners/{id}/pets/new` |
| Edit pet form | `http://localhost:8080/owners/{id}/pets/{petId}/edit` |
| New visit form | `http://localhost:8080/owners/{id}/pets/{petId}/visits/new` |
| Vet list | `http://localhost:8080/vets.html` |
| Error demo | `http://localhost:8080/oups` |

## Pull Request Command

```bash
gh pr create \
  --base main \
  --head "$(git branch --show-current)" \
  --title "<title>" \
  --body "<body>"
```

## Known Test Environment Constraints

- Database is H2 in-memory, auto-initialized at startup — no external DB setup needed
- Pre-seeded with 10 owners, 6 pet types, multiple vets with specialties, pets, and visits
- App runs on Jetty (embedded, launched via Maven plugin) — not Tomcat, not Spring Boot
