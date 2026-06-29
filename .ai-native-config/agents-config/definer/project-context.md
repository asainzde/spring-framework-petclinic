# Definer Context — spring-framework-petclinic

## Architecture Patterns

This is a traditional Spring Framework MVC application (NOT Spring Boot). All design decisions must respect:

- **Layered architecture**: Controller → Service (ClinicService) → Repository → Database
- **Repository pattern**: 3 parallel implementations (`jpa`, `jdbc`, `spring-data-jpa`) selected via Spring profile
- **XML-first configuration**: new beans go in the appropriate `src/main/resources/spring/*.xml` file
- **No auto-configuration**: beans must be explicitly declared in XML or within explicit `<context:component-scan>` directives in XML

## Module Structure

New features follow this structure:

| Artifact | Location |
|---|---|
| Model entity | `model/` with JPA annotations |
| Repository interface | `repository/` |
| Repository impl (JPA) | `repository/jpa/` (profile: `jpa`) |
| Repository impl (JDBC) | `repository/jdbc/` (profile: `jdbc`) |
| Repository impl (Spring Data) | `repository/springdatajpa/` (profile: `spring-data-jpa`) |
| Service method | `ClinicService` interface + `ClinicServiceImpl` |
| Controller | `web/` as `@Controller` |
| JSP view | `src/main/webapp/WEB-INF/jsp/<feature>.jsp` |
| Spring XML bean | Update relevant `src/main/resources/spring/*.xml` |
| DB schema change | Update `src/main/resources/db/{h2,mysql,postgresql}/schema.sql` and `data.sql` |

## Naming Conventions

- Controller classes: `<Feature>Controller.java`
- Repository interfaces: `<Entity>Repository.java`
- Service: only `ClinicService` (single service — add methods there, do not create new services)
- Model entities: singular noun (`Owner`, `Pet`, `Visit`, `Specialty`)
- Test classes: **must end in `*Tests.java`** (plural) — Surefire silently ignores `*Test.java`
- JSP files: lowercase hyphenated (`edit-owner.jsp`, `find-owners.jsp`, `owner-details.jsp`)

## Key Constraints

- Do NOT introduce Spring Boot dependencies or starters
- Do NOT add `application.properties` or `application.yml`
- Jackson 3.x uses `tools.jackson` groupId — do not use `com.fasterxml.jackson`
- `<parameters>true</parameters>` in `pom.xml` is load-bearing — do not remove
- No `web.xml` — servlet registration is done programmatically by `PetclinicInitializer`
- Database schema changes require updating SQL scripts for all three dialects: H2, MySQL, PostgreSQL
- No Flyway/Liquibase — schema is applied via `<jdbc:initialize-database>` on every startup

## Domain Model

The petclinic domain:
- **Owner** — a person who brings pets; has address, city, telephone
- **Pet** — belongs to an Owner; has name, birthDate, type (PetType); may have a photo (BLOB)
- **PetType** — species/category: cat, dog, lizard, snake, bird, hamster
- **Visit** — an appointment for a Pet at the clinic; has date, description
- **Vet** — a veterinarian; has firstName, lastName, one or more Specialties
- **Specialty** — area of expertise (radiology, dentistry, surgery, etc.)
