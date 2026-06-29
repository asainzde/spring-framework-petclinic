# Impacted Components

## Document control

| Field | Value |
|---|---|
| Artifact ID | `impacted-components` |
| Artifact path | `./analysis/impacted-components.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `findings`, `target-context`, `src/main/java/`, `src/main/resources/`, `pom.xml`, `pyproject.toml` |
| Confidence | `High` |

## Purpose

Identify and document all components impacted by the migration of the Spring Framework Petclinic backend to Python/FastAPI. This includes both source (Java) components to be replaced and target (Python) components to be created.

## Scope

### In scope

- All Java source components (classes, packages, configuration files, build files)
- Target Python components (to be created)
- Couplings and dependencies between components
- Components requiring human validation

### Out of scope

- Migration implementation plan
- Task breakdown

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-IC-001` | `src/main/java/org/springframework/samples/petclinic/` | code | Complete Java source tree | High |
| `EV-IC-002` | `src/main/resources/spring/*.xml` | code | Spring XML configuration | High |
| `EV-IC-003` | `src/main/resources/db/` | code | Database schema and data scripts | High |
| `EV-IC-004` | `src/main/webapp/` | code | JSP views and static resources | High |
| `EV-IC-005` | `pom.xml` | code | Maven build configuration | High |
| `EV-IC-006` | `pyproject.toml` | code | Python project configuration | High |
| `EV-IC-007` | `AGENTS.md` | doc | Architecture and test documentation | High |
| `EV-IC-008` | DEC-001 to DEC-017 | user | User decisions (hybrid architecture retains JSP) | High |
| `EV-IC-009` | `src/main/java/org/springframework/samples/petclinic/repository/` | code | Three repository implementations | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-IC-001` | JSP views and webapp resources continue unchanged on Java backend (hybrid phase) | High — if JSP must be served differently, scope expands | Confirm hybrid deployment design | OPEN |
| `ASM-IC-002` | All Java source components under `src/main/java/` will be replaced by equivalent Python modules | High — full backend replacement | None | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-IC-001` | Python target source directory structure not yet defined | Low | Agent | Define petclinic_api/ package structure | OPEN |
| `ISS-IC-002` | New REST API endpoints for previously JSP-only pages (e.g., owner creation/edit form POST) need definition | Low | Agent | Define complete REST API surface | OPEN |

## Component inventory

| Component ID | Name | Type | Current responsibility | Evidence | Criticality | Modernization impact | Related rules | Related flows | Risks |
|---|---|---|---|---|---|---|---|---|---|
| `CMP-001` | model (Java package) | package | Domain entities: BaseEntity, NamedEntity, Person, Owner, Pet, PetType, Vet, Specialty, Visit, Vets | EV-IC-001 | Critical | Full replacement: JPA entities → SQLAlchemy models. 9 entity classes must be converted. | BR-001 to BR-019 | All | Low — straightforward ORM mapping |
| `CMP-002` | service (Java package) | package | ClinicService interface + ClinicServiceImpl implementation | EV-IC-001 | Critical | Full replacement: Spring @Service → Python service module. 9 methods to implement. | BR-005, BR-009, BR-010 | All | Low — thin facade layer |
| `CMP-003` | web (Java package) | package | Spring MVC controllers (5 controllers) | EV-IC-001 | Critical | Full replacement: @Controller → FastAPI route handlers. ~14 HTTP endpoints to define. | BR-001 to BR-012 | All | Low — straightforward mapping |
| `CMP-004` | repository.jdbc (Java package) | package | JDBC repository implementation (4 classes + helpers: JdbcPet, JdbcPetRowMapper, JdbcVisitRowMapper, JdbcPetVisitExtractor, OneToManyResultSetExtractor) | EV-IC-001, EV-IC-009 | High | Full replacement: consolidated into SQLAlchemy ORM. Custom SQL + result mapping patterns must be accommodated. | BR-003, BR-005, BR-009 | Owner/Pet/Visit flows | Medium — JDBC uses multi-query approach vs JPA JOIN FETCH |
| `CMP-005` | repository.jpa (Java package) | package | JPA repository implementation (4 classes using EntityManager) | EV-IC-001, EV-IC-009 | High | Full replacement: JPQL queries → SQLAlchemy queries. JOIN FETCH patterns must be replicated. | BR-003, BR-005, BR-009 | Owner/Pet/Visit flows | Low — SQLAlchemy supports equivalent eager loading |
| `CMP-006` | repository.springdatajpa (Java package) | package | Spring Data JPA repository (4 interfaces) | EV-IC-001, EV-IC-009 | High | Full replacement: Spring Data query magic → explicit SQLAlchemy queries. | BR-003, BR-005, BR-009 | Owner/Pet/Visit/Vet flows | Low — all queries are explicit via @Query annotations |
| `CMP-007` | PetclinicInitializer | class | Entry point: extends AbstractDispatcherServletInitializer, configures root + servlet contexts, profiles, multipart, filters | EV-IC-001 | Medium | Full replacement: Python/FastAPI application bootstrap (uvicorn, lifespan events, middleware) | — | All | Low |
| `CMP-008` | business-config.xml | config | Service layer, repository, transaction, caching configuration | EV-IC-002 | High | Full replacement: Python dependency injection + SQLAlchemy configuration | BR-010 | All | Low |
| `CMP-009` | datasource-config.xml | config | DataSource, JDBC properties, DB initialization | EV-IC-002 | High | Full replacement: SQLAlchemy engine + session configuration | — | All | Low |
| `CMP-010` | mvc-core-config.xml | config | MVC setup, controllers, validators, exception handling, multipart, static resources | EV-IC-002 | High | Full replacement: FastAPI app configuration, middleware, exception handlers | — | All | Low |
| `CMP-011` | mvc-view-config.xml | config | View resolvers, content negotiation, JSP + XML views | EV-IC-002 | Medium | Not directly replaced (hybrid phase keeps JSP on Java). REST API returns JSON only. | BR-010 | Vets | Low |
| `CMP-012` | tools-config.xml | config | AOP, cache, JMX | EV-IC-002 | Medium | Full replacement: Python caching library integration. AOP/JMX not needed (monitoring optional). | BR-010 | Vets (cached) | Low |
| `CMP-013` | data-access.properties | config | JDBC/JPA connection properties | EV-IC-003 | Medium | Full replacement: SQLAlchemy connection string in Python configuration | — | All | Low |
| `CMP-014` | DB schema (H2, HSQLDB, MySQL, PostgreSQL) | data | Database schema scripts (7 tables) | EV-IC-003 | Critical | Full replacement: SQLAlchemy declarative models with auto-create. Multi-db-variant scripts consolidated to SQLite (dev). | BR-015 | All | Medium — SQL dialect differences |
| `CMP-015` | DB seed data (data.sql) | data | Seed data scripts (4 DB variants) | EV-IC-003 | High | Full replacement: Python seed data script or SQLAlchemy fixtures | BR-015 | All | Low |
| `CMP-016` | JSP views (src/main/webapp/WEB-INF/jsp/) | UI | 9 JSP view files for rendering | EV-IC-004 | Low (not migrated) | Not migrated in Phase 2 (hybrid phase). JSP continues on Java backend. | — | All (UI) | Low — no migration needed |
| `CMP-017` | Static resources (webjars, CSS, images) | UI | Bootstrap 5.3.8, Font Awesome, Flatpickr, custom CSS | EV-IC-004, EV-IC-005 | Low (not migrated) | Continue on Java backend during hybrid phase | — | All (UI) | Low |
| `CMP-018` | pom.xml | build | Maven build definition, 100+ dependencies, plugins | EV-IC-005 | Medium | Full replacement: pyproject.toml with Python dependencies | — | All | Low |
| `CMP-019` | pyproject.toml (existing) | build | Current Python scaffold (to be extended) | EV-IC-006 | Medium | Significant extension: add SQLAlchemy, cache, test dependencies; rename to petclinic-api | — | All | Low |
| `CMP-020` | Test suite (Java) | test | 14 test classes, 84 test methods | EV-IC-007 | Critical | Not replaced. Used as reference for dual-run parity tests. Existing tests continue passing. | All | All | Low |
| `CMP-021` | PetController.applyPhotoToModel | method | Photo upload validation + storage logic | EV-IC-001 | Medium | Migration: convert to Python with Pillow validation, Base64 or file storage | BR-005, BR-006, BR-019 | Pet creation/update | Medium — binary data handling in REST |
| `CMP-022` | PetValidator (Java) | class | Custom Spring Validator for Pet entity | EV-IC-001 | Medium | Migration: replace with Pydantic model validation + custom validators | BR-005, BR-006, BR-036 | Pet creation/update | Low |
| `CMP-023` | PetTypeFormatter (Java) | class | Formatter for PetType (string ↔ entity conversion) | EV-IC-001 | Low | Migration: not needed. REST API uses type IDs directly. | BR-011 | Pet type listing | Low |
| `CMP-024` | CallMonitoringAspect (Java) | class | AOP monitoring aspect for @Repository methods | EV-IC-002 | Low | Optional migration. Python equivalent: middleware or decorator for performance monitoring. | — | All (monitoring) | Low — not required for functional parity |

## Couplings

| Coupling ID | Source component | Target component | Coupling type | Evidence | Modernization concern |
|---|---|---|---|---|---|
| `COUP-001` | web (controllers) | ClinicServiceImpl | runtime (DI) | EV-IC-001 | Controllers depend on service interface; FastAPI routes depend on service layer — same pattern |
| `COUP-002` | ClinicServiceImpl | repository.* (all 3 impls) | runtime (DI via constructor) | EV-IC-001 | Service depends on repository interfaces; Python service depends on SQLAlchemy repository — same pattern |
| `COUP-003` | JDBC repository impl | db schema | compile (SQL strings) | EV-IC-009, EV-IC-003 | JDBC has hardcoded SQL that mirrors schema; SQLAlchemy ORM abstracts this |
| `COUP-004` | JPA repository impl | entity model | compile (JPQL) | EV-IC-009, EV-IC-001 | JPQL queries reference entity fields; SQLAlchemy equivalent references model attributes |
| `COUP-005` | Spring Data JPA repository | entity model | compile (method naming) | EV-IC-009, EV-IC-001 | Spring Data derives queries from method names; SQLAlchemy uses explicit queries |
| `COUP-006` | View resolvers (mvc-view-config.xml) | JSP files | runtime (view resolution) | EV-IC-002, EV-IC-004 | JSP views coupled to controller return values; REST API eliminates this coupling |
| `COUP-007` | PetclinicInitializer | business-config.xml, tools-config.xml | compile (XML config loading) | EV-IC-001 | Root context loaded from XML files; FastAPI equivalent loads config programmatically |
| `COUP-008` | Controller test classes | ClinicService (mock) | test (Mockito mock) | EV-IC-007 | Controller tests mock the service layer; Python equivalent: httpx TestClient with mocked service |
| `COUP-009` | Service test classes | real DB (H2) | test (integration) | EV-IC-007 | Service tests run against in-memory H2; Python equivalent: pytest with SQLite in-memory |
| `COUP-010` | Caffeine CacheManager | ClinicServiceImpl.findVets() | runtime (@Cacheable annotation) | EV-IC-002 | Caching of vets list; Python equivalent: decorator-based caching on service method |

## Components needing human validation

| Component ID | Validation question | Reason |
|---|---|---|
| CMP-004 | JDBC repository contains custom SQL patterns (e.g., OneToManyResultSetExtractor) — can SQLAlchemy lazy loading cover these patterns, or are explicit SQL joins needed? | JDBC uses multi-query loading; SQLAlchemy relationship loading must produce equivalent results |
| CMP-021 | Photo upload: should photos be stored as Base64 in JSON, as multipart file upload, or stored on filesystem? | REST API design choice with significant implementation impact |
| CMP-016/017 | JSP views and static resources — do they remain fully unchanged on the Java backend during hybrid phase, or do they require modification (e.g., API URLs)? | Impacts hybrid architecture complexity and deployment |
| CMP-024 | Is the CallMonitoringAspect (JMX monitoring) required in the Python backend, or can it be dropped? | Operational requirement not yet specified |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| findings (FND-001 to FND-042) | impacted-components | input | All findings reference specific components |
| target-context | impacted-components | input | Source/target root mapping |
| impacted-components | modernization-candidates | input | Component impact feeds candidate analysis |
| impacted-components | risk-register | input | Component risks feed into risk register |
| impacted-components | architecture-impact | input | Component changes inform architecture impact |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — 24 components identified, 10 couplings documented |
