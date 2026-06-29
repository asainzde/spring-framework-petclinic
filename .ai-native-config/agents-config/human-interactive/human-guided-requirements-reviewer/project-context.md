# Requirements Reviewer Context — spring-framework-petclinic

## Domain Vocabulary

| Term | Meaning |
|---|---|
| Owner | A person who brings pets to the clinic |
| Pet | An animal belonging to an owner |
| PetType | Species/category: cat, dog, lizard, snake, bird, hamster |
| Visit | A clinic appointment for a specific pet |
| Vet | A veterinarian who works at the clinic |
| Specialty | An area of expertise for a vet (e.g., radiology, dentistry, surgery) |

## Prior Architectural Decisions

- Spring Framework 7.x (NOT Spring Boot) — XML configuration, WAR packaging
- Views are JSP — no modern frontend framework (no React, Angular, Thymeleaf)
- Single service: `ClinicService` (all business logic goes through this interface)
- Three persistence implementations exist (`jpa`, `jdbc`, `spring-data-jpa`) behind a single repository interface pattern
- No REST API with Swagger — Vets are the only entity with JSON/XML endpoints (`/vets.json`, `/vets.xml`)
- Database seeded via SQL scripts on every startup (no Flyway/Liquibase)
- Jackson 3.x: groupId `tools.jackson` (not `com.fasterxml.jackson`)

## Review Focus Areas

When reviewing requirements for this project, verify:
1. Changes do not require Spring Boot or modern frontend frameworks
2. New data model changes account for all three DB dialects (H2, MySQL, PostgreSQL)
3. UI requirements are achievable with JSP and Spring MVC (no SPA-style routing or client-side state)
4. The `change_scope` is correctly set (`frontend` / `backend` / `backend+frontend`)
5. Pure `backend` changes are rare in this app — almost everything has a UI counterpart
