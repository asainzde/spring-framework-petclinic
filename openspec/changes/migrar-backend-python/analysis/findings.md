# Findings

## Document control

| Field | Value |
|---|---|
| Artifact ID | `findings` |
| Artifact path | `./analysis/findings.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `modernization-setup`, `target-context`, `tech-inventory`, `assumptions-log`, `open-issues-log`, `code-analysis`, `src/`, `pom.xml`, `pyproject.toml` |
| Confidence | `High` |

## Purpose

Record technical and functional findings from code analysis of the Spring Framework Petclinic source code, identifying facts and inferences relevant to the Python/FastAPI migration.

## Scope

### In scope

- Architecture findings (layer separation, design patterns, coupling)
- Dependency findings (framework usage, library dependencies)
- Security findings (authentication, authorization, vulnerabilities)
- Testing findings (coverage, test patterns, quality)
- Business logic findings (rules embedded in controllers, service layer)
- Data findings (schema, relationships, constraints, initial data)
- Configuration findings (Spring XML config, profiles, property files)

### Out of scope

- Migration plan or tasks
- Code changes
- Timeline estimates

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-FND-001` | `src/main/java/org/springframework/samples/petclinic/` | code | Complete application source code | High |
| `EV-FND-002` | `src/test/java/org/springframework/samples/petclinic/` | code | Complete test source code | High |
| `EV-FND-003` | `./mvnw verify` (execution) | execution | 84 tests, 0 failures | High |
| `EV-FND-004` | JaCoCo coverage report | tool | 82.2% line, 71.6% branch, 86.6% method, 94.4% class | High |
| `EV-FND-005` | `src/main/resources/spring/*.xml` | code | 5 XML config files (business-config, datasource-config, mvc-core-config, mvc-view-config, tools-config) | High |
| `EV-FND-006` | `src/main/resources/db/h2/schema.sql` | code | H2 database schema | High |
| `EV-FND-007` | `src/main/resources/db/h2/data.sql` | code | Seed data (10 owners, 13 pets, 6 vets, 4 visits, 6 types, 3 specialties) | High |
| `EV-FND-008` | `src/main/resources/spring/data-access.properties` | code | JDBC/JPA property placeholders | High |
| `EV-FND-009` | AGENTS.md | doc | Architecture documentation, test quirks, commands | High |
| `EV-FND-010` | `pom.xml` | code | Maven build file with all dependencies and plugins | High |
| `EV-FND-011` | `pyproject.toml` | code | Python/FastAPI scaffold | High |
| `EV-FND-012` | DEC-001 through DEC-017 | user | User decisions on target technology and architecture | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-FND-001` | Existing test suite (84 tests) adequately exercises all business-critical paths | High | Map tests to functional flows in Phase 3 | OPEN |
| `ASM-FND-002` | Three repository implementations can be reduced to single SQLAlchemy ORM without loss of functionality | Medium | Compare each impl's query behavior in Phase 3 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-FND-001` | Photo upload feature: photo byte[] + contentType in Pet entity adds complexity to REST API design | Low | Agent | Include in API design scope | OPEN |

## Findings table

| Finding ID | Category | Finding | Fact / Inference | Evidence | Impact | Severity | Related components | Needs validation |
|---|---|---|---|---|---|---|---|---|
| `FND-001` | architecture | Application is a classic 3-layer monolith (Controller → Service → Repository) with dependency injection via constructor | Fact | EV-FND-001, EV-FND-005 | Straightforward to map to FastAPI structure; each layer maps cleanly to Python equivalents (FastAPI routes → service layer → SQLAlchemy) | Low | All | NO |
| `FND-002` | architecture | Service layer is a thin facade (`ClinicServiceImpl`) with 9 methods, all delegating directly to repositories | Fact | EV-FND-001 | Business logic is minimal in service layer; most logic is in controllers (validation, pagination, view logic) | Low | ClinicService, ClinicServiceImpl | NO |
| `FND-003` | architecture | Three parallel repository implementations exist (JDBC, JPA, Spring Data JPA), each with subtle query differences | Fact | EV-FND-001 | Migration must reconcile behavioral differences; JDBC uses explicit SQL, JPA uses JPQL, Spring Data JPA uses derived queries + @Query annotations | Medium | repository.jdbc, repository.jpa, repository.springdatajpa | YES |
| `FND-004` | architecture | Profile-based bean selection via @Profile annotation and XML configuration (jpa default, jdbc, spring-data-jpa) | Fact | EV-FND-005 | Python/FastAPI has no equivalent profile system; target SQLAlchemy ORM replaces all 3 | Low | business-config.xml | NO |
| `FND-005` | dependency | Spring Framework 7.0.6 with XML configuration — no Spring Boot auto-configuration | Fact | EV-FND-010 | Migration to Python/FastAPI eliminates Spring entirely; no compatibility concerns with Python-native frameworks | Low | All | NO |
| `FND-006` | dependency | Jackson 3.1.1 (tools.jackson groupId) for JSON serialization | Fact | EV-FND-010 | Target stack uses FastAPI/Pydantic; no Jackson dependency needed | Low | All | NO |
| `FND-007` | dependency | Hibernate 7.3.0.Final with JPA 3.2 API | Fact | EV-FND-010 | Target uses SQLAlchemy ORM; entity annotations (JPA) must be converted to SQLAlchemy model declarations | Medium | model/, repository.jpa | NO |
| `FND-008` | dependency | Caffeine cache 3.2.3 for @Cacheable("vets") on findVets() | Fact | EV-FND-005, EV-FND-010 | Must implement equivalent caching in Python; cachetools or aiocache are lightweight alternatives | Low | ClinicServiceImpl, tools-config.xml | YES |
| `FND-009` | dependency | Hibernate Validator 9.1.0.Final for Bean Validation (@NotEmpty, @Digits) | Fact | EV-FND-010 | Target uses Pydantic for validation; @NotEmpty → Pydantic Field(min_length=1), @Digits → Field validation | Low | model/ | NO |
| `FND-010` | security | Application has NO authentication or authorization | Fact | EV-FND-001 | No security concerns to migrate; all endpoints are publicly accessible | Low | All | NO |
| `FND-011` | testing | 84 tests pass with 0 failures across all profiles | Fact | EV-FND-003 | Strong baseline for functional parity validation | Low | All | NO |
| `FND-012` | testing | 82.2% line coverage, 71.6% branch coverage | Fact | EV-FND-004 | Good coverage of application code; some controller branches untested | Low | All | NO |
| `FND-013` | testing | Service tests (36 of 84) run against real H2 database; controller tests use Mockito mocks | Fact | EV-FND-002 | Service integration tests validate actual JPA/JDBC queries; controller tests validate HTTP behavior | Low | service/, web/ | NO |
| `FND-014` | business | Owner search: findByLastName uses LIKE prefix match (e.g., "Davis" matches "Davis", "Davisson") | Fact | EV-FND-001, EV-FND-002 | Business rule: last name search is a prefix match, not exact | Low | OwnerRepository, OwnerController | YES |
| `FND-015` | business | Owner search with empty lastName returns ALL owners (no results filter) | Inference | EV-FND-001 (OwnerController.processFindForm) | When lastName is empty string, no WHERE clause is applied; returns all owners | Medium | OwnerController | YES |
| `FND-016` | business | Owner search with 1 result auto-redirects to owner detail page | Fact | EV-FND-001 (OwnerController.processFindForm) | UX behavior: single search result bypasses list view | Low | OwnerController | NO |
| `FND-017` | business | Owner search with 0 results returns form with `notFound` error | Fact | EV-FND-001, EV-FND-002 | UX behavior: no results shows error on form, not 404 | Low | OwnerController | YES |
| `FND-018` | business | Pet visits sorted by date descending | Fact | EV-FND-001 (Pet.getVisits uses TreeSet with Comparator) | Business rule: most recent visit first | Low | Pet, PetTests | YES |
| `FND-019` | business | Owner pets sorted alphabetically, case-insensitive | Fact | EV-FND-001 (Owner.getPets uses TreeSet with case-insensitive comparator) | Business rule: pets listed alphabetically regardless of case | Low | Owner, OwnerTests | YES |
| `FND-020` | business | Vet specialties sorted alphabetically, case-insensitive | Fact | EV-FND-001 (Vet.getSpecialties uses TreeSet with case-insensitive comparator) | Business rule: specialties listed alphabetically | Low | Vet, VetTests | YES |
| `FND-021` | business | Visit.date defaults to LocalDate.now() if not set | Fact | EV-FND-001 (Visit constructor) | Business rule: new visit defaults to today if date not provided | Low | Visit, VisitController | YES |
| `FND-022` | business | Photo upload restricted to JPEG/PNG, max 1 MB | Fact | EV-FND-001 (PetController.applyPhotoToModel) | Business rule: photo validation; only JPEG/PNG allowed, max 1 MB | Medium | PetController | YES |
| `FND-023` | business | Owner fields: firstName, lastName, address, city, telephone. Telephone format: @Digits(integer=10, fraction=0) | Fact | EV-FND-001 (Owner entity) | Business rule: telephone must be numeric, max 10 digits | Low | Owner | YES |
| `FND-024` | business | Pet has photo (BLOB) and photoContentType (VARCHAR) fields | Fact | EV-FND-001 (Pet entity) | Binary photo stored in database; non-trivial REST API consideration | Medium | Pet, PetController | YES |
| `FND-025` | data | 7 tables: vets, specialties, vet_specialties, types, owners, pets, visits | Fact | EV-FND-006 | Well-normalized schema; straightforward to model in SQLAlchemy | Low | model/ | NO |
| `FND-026` | data | Cascade from Owner to Pets (CascadeType.ALL) and from Pets to Visits (CascadeType.ALL) | Fact | EV-FND-001 | ORM cascade behavior must be replicated in SQLAlchemy | Medium | Owner, Pet | YES |
| `FND-027` | data | EAGER fetch on Pet.visits and Vet.specialties | Fact | EV-FND-001 | Performance consideration: EAGER loading may lead to N+1 queries; SQLAlchemy can control via lazy loading | Low | Pet, Vet | NO |
| `FND-028` | data | ID generation: GenerationType.IDENTITY on all entities | Fact | EV-FND-001 | SQLAlchemy equivalent: autoincrement=True; SQLite autoincrement supported | Low | model/ | YES |
| `FND-029` | data | JPA repository findById uses LEFT JOIN FETCH to eagerly load owner.pets | Fact | EV-FND-001 (JpaOwnerRepositoryImpl, SpringDataOwnerRepository) | Service method always loads owner with pets; must replicate in SQLAlchemy | Low | OwnerRepository | YES |
| `FND-030` | data | JDBC repository loads data with 3 separate SQL queries (owner + pet + visit) using OneToManyResultSetExtractor | Fact | EV-FND-001 (JdbcOwnerRepositoryImpl) | JDBC impl uses multi-query approach with custom result mapping | Medium | repository.jdbc | YES |
| `FND-031` | config | Spring profiles define repository selection; default profile = "jpa" (hardcoded in PetclinicInitializer) | Fact | EV-FND-005, EV-FND-001 (PetclinicInitializer.java) | Target SQLAlchemy replaces all 3; no equivalent profile mechanism needed in Python | Low | PetclinicInitializer | NO |
| `FND-032` | config | Caching configuration: CaffeineCacheManager with cache names "default" and "vets" | Fact | EV-FND-005 | findVets() is cached; Python equivalent needed | Low | tools-config.xml | NO |
| `FND-033` | config | Exception handling: SimpleMappingExceptionResolver maps all exceptions to "exception" view | Fact | EV-FND-005 | FastAPI equivalent: exception handlers returning JSON error responses | Low | CrashController, mvc-core-config.xml | NO |
| `FND-034` | config | Multipart configuration: max 1 MB per file, max 2 MB per request, temp to disk | Fact | EV-FND-001 (PetclinicInitializer.customizeRegistration) | FastAPI equivalent: UploadFile with size validation | Low | PetclinicInitializer | NO |
| `FND-035` | business | Vets endpoint returns JSON, XML, and HTML views based on content negotiation (Accept header or .json/.xml suffix) | Fact | EV-FND-001 (VetController) | Target REST API will return JSON only; XML and HTML views deprecated | Low | VetController | YES |
| `FND-036` | business | PetController has custom PetValidator that validates name (required), type (required if new), birthDate (required) | Fact | EV-FND-001 | Must replicate validation rules in Pydantic models | Low | PetController, PetValidator | YES |
| `FND-037` | business | OwnerController has @InitBinder preventing id field binding (security measure to prevent ID tampering) | Fact | EV-FND-001 | Security pattern: ID assignment not allowed via form submission; Pydantic equivalent with read-only fields | Low | OwnerController | NO |
| `FND-038` | business | Visit update not supported: VisitRepository.save() for JDBC throws UnsupportedOperationException | Fact | EV-FND-001 (JdbcVisitRepositoryImpl), EV-FND-002 | Visit is insert-only (no update endpoint). Service interface has `saveVisit(Visit)` that always inserts | Low | VisitRepository, JdbcVisitRepositoryImpl | YES |
| `FND-039` | data | Seed data: 10 specific owners with known addresses, 13 pets with specific types and owners, 4 visits with dates | Fact | EV-FND-007 | Seed data must be ported to Python for parity testing | Low | (seed data) | YES |
| `FND-040` | testing | Test naming convention: only `**/*Tests.java` is picked up by Surefire (the `s` is required) | Fact | EV-FND-009 (AGENTS.md) | Test infrastructure quirk; no impact on migration | Low | pom.xml | NO |
| `FND-041` | architecture | AOP: CallMonitoringAspect monitors @Repository methods and exposes via JMX (call count + execution time) | Fact | EV-FND-005 (tools-config.xml) | Operational monitoring capability; may not need Python equivalent | Low | tools-config.xml | YES |
| `FND-042` | dependency | WebJars: Bootstrap 5.3.8, Font Awesome 4.7.0, Flatpickr 4.6.13 | Fact | EV-FND-010 | Frontend dependencies; hybrid approach keeps JSP serving them | Low | pom.xml | NO |

## High-severity findings

| Finding ID | Why it matters | Required action before Phase 4 |
|---|---|---|
| `FND-003` | Three repository implementations have different SQL/JPQL — must reconcile into one SQLAlchemy ORM | Compare all 3 repository implementations' query behavior and verify SQLAlchemy ORM produces equivalent results for each CRUD operation |
| `FND-014` through `FND-017` | Owner search behavior (prefix match, empty search returns all, single result redirect, no-results error) must be replicated exactly in REST API | Ensure FastAPI owner search endpoints replicate all four business rules |
| `FND-022` | Photo upload validation (JPEG/PNG only, 1 MB max) is a significant REST API consideration | Include photo upload in the API contract and FastAPI implementation |
| `FND-024` | Binary photo storage in database requires careful handling in REST API | Decide on Base64 encoding vs multipart file upload for photo service |
| `FND-026` | Cascade operations must be replicated in SQLAlchemy to ensure data integrity | Configure SQLAlchemy cascade = "all, delete-orphan" on Owner.pets and Pet.visits |
| `FND-030` | JDBC repository's multi-query loading pattern differs from JPA's JOIN FETCH; target SQLAlchemy must cover both patterns | Ensure SQLAlchemy relationship loading can match both lazy and eager patterns |
| `FND-038` | Visit is insert-only (no update); verify target REST API design preserves this constraint | REST API should not expose PUT/PATCH for visits |

## Superseded findings

| Finding ID | Superseded by | Reason | Date |
|---|---|---|---|
| — | — | — | — |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| all source code | FND-001 through FND-042 | evidence | Findings derived from direct code analysis |
| EV-FND-003 | FND-011, FND-012, FND-013 | evidence | Test execution confirms findings |
| user decisions | FND-001, FND-005, FND-010 | context | User decisions inform finding classification |
| findings | business-rules | input | Business logic findings feed into business rules catalog |
| findings | impacted-components | input | Architectural findings feed into component impact analysis |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — 42 findings recorded across all categories |
