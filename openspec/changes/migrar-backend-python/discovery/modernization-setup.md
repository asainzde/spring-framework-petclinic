# Modernization Setup

## Document control

| Field | Value |
|---|---|
| Artifact ID | `modernization-setup` |
| Artifact path | `./discovery/modernization-setup.md` |
| Phase | `Phase 1 - Intake` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `questionnaire`, `decisions-log`, `assumptions-log`, `open-issues-log`, `code-analysis` |
| Confidence | `High` |

## Purpose

Define objectives, scope, target state, constraints and initial expectations for the migration of the Spring Framework Petclinic (Java) backend to Python/FastAPI.

## Scope

### In scope

- Business objective and current pain points
- Target state definition
- In-scope and out-of-scope items
- Constraints, NFRs, migration strategy
- Compatibility, data, deployment, testing, parity, and rollback expectations

### Out of scope

- Implementation-level decisions
- Technical design details (Phase 2)
- Code-level analysis (Phase 2)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-MS-001` | Q-001 to Q-019 | user | All user decisions and preferences | High |
| `EV-MS-002` | DEC-001 to DEC-017 | decisions-log | Formalized decisions | High |
| `EV-MS-003` | AGENTS.md, pom.xml, src/ | code | Source project architecture | High |
| `EV-MS-004` | pyproject.toml | code | Target project scaffold | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| ASM-001 | Existing Java tests can serve as parity baseline | Medium | Run `./mvnw verify` in Phase 2 | OPEN |
| ASM-004 | Three repository impls can be consolidated into one SQLAlchemy ORM | Medium | Analyze in Phase 2 | OPEN |
| ASM-005 | Docker containerization is sufficient for deployment | Low | Clarify in Phase 3 | OPEN |
| ASM-008 | JSP views will continue unchanged on Java backend during hybrid phase | Medium | Validate in Phase 2/3 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| ISS-001 | Hybrid architecture integration approach undecided | Medium | User | Evaluate options in Phase 2 | OPEN |
| ISS-002 | Rollback strategy not decided | Medium | User | Determine approach | OPEN |
| ISS-004 | Repository consolidation feasibility | Medium | Agent | Analyze in Phase 2 | OPEN |
| ISS-005 | Python caching library choice | Low | Agent | Evaluate in Phase 2 | OPEN |
| ISS-006 | Test baseline verification | Low | Agent | Run Java tests in Phase 2 | OPEN |

## Business objective

Modernize the Spring Framework Petclinic (Java) backend by migrating it to a Python/FastAPI stack, replacing the legacy Java/Spring MVC/JSP architecture with a modern Python ecosystem.

## Current pain points

| Pain point ID | Description | Business impact | Evidence |
|---|---|---|---|
| `PP-001` | Legacy Java/Spring Framework stack with XML configuration, no auto-configuration | Higher maintenance burden, less developer productivity | AGENTS.md, pom.xml |
| `PP-002` | WAR packaging requiring servlet container (Jetty) | Heavy deployment model, not cloud-native | AGENTS.md, pom.xml |
| `PP-003` | JSP view technology (no modern frontend framework) | Poor developer experience, harder to build modern UIs | AGENTS.md, src/main/webapp/WEB-INF/jsp/ |

## Target state

A Python/FastAPI REST API (`petclinic-api`) that provides JSON-based CRUD operations for the petclinic domain (owners, pets, vets, visits, specialties) using SQLAlchemy ORM with SQLite (dev), containerized via Docker, with in-memory caching and dual-run parity testing against the original Java backend. The existing Java JSP frontend continues to serve during a hybrid transition phase.

## In scope

| Scope ID | Item | Rationale |
|---|---|---|
| `S-IN-001` | Full functional parity: owners, pets, vets, visits, specialties CRUD | User decision (Q-007) |
| `S-IN-002` | All three persistence backends consolidated into SQLAlchemy ORM | User decision (Q-004, Q-014) |
| `S-IN-003` | FastAPI RESTful JSON API | User decision (Q-002, Q-015) |
| `S-IN-004` | Hybrid architecture — maintain existing JSP frontend | User decision (Q-003) |
| `S-IN-005` | Docker containerization | User decision (Q-008) |
| `S-IN-006` | In-memory caching equivalent to Caffeine @Cacheable | User decision (Q-016) |
| `S-IN-007` | Dual-run parity testing (Java vs Python) | User decision (Q-013) |
| `S-IN-008` | SQLite via SQLAlchemy for dev database | User decision (Q-009) |
| `S-IN-009` | Rename project from gitlab-pipeline-api to petclinic-api | User decision (Q-012) |

## Out of scope

| Scope ID | Item | Rationale |
|---|---|---|
| `S-OUT-001` | Frontend framework migration (JSP replacement) | Hybrid approach keeps JSP; frontend separate initiative |
| `S-OUT-002` | UI/UX redesign | Focus is backend migration only |
| `S-OUT-003` | Database migration to production-grade DB (MySQL/PostgreSQL) | H2/SQLite for dev; production DB decision deferred |
| `S-OUT-004` | CI/CD pipeline changes (beyond Docker configuration) | Existing CI continues; new CI for Python can be added later |
| `S-OUT-005` | Replicating Spring XML configuration patterns in Python | User decided to use Python-native patterns (Q-019) |

## Constraints

| Constraint ID | Type | Description | Impact | Source |
|---|---|---|---|---|
| `CON-001` | business | No specific constraints identified | None | Q-017 |

## Non-functional requirements

| NFR ID | Category | Requirement | Measurement | Priority |
|---|---|---|---|---|
| `NFR-001` | compatibility | RESTful JSON API should match behavior of existing Java service layer | All functional tests pass on both backends | High |
| `NFR-002` | reliability | In-memory caching for vets list (equivalent to Caffeine @Cacheable) | Cache hit ratio measurable | Medium |
| `NFR-003` | portability | Containerized deployment via Docker | Docker image builds successfully | High |
| `NFR-004` | maintainability | Use Python-native patterns (SQLAlchemy ORM, FastAPI Depends, Pydantic) | Code idiomatic to Python | Medium |

## Migration strategy preference

| Preference | Value | Reason | Status |
|---|---|---|---|
| Hybrid (strangler fig) | Build Python REST API alongside Java backend, maintain JSP frontend on Java | Iterative migration, no frontend disruption, incremental feature migration | CONFIRMED |

## Compatibility requirements

| Requirement ID | Description | Required compatibility | Validation method |
|---|---|---|---|
| `COMP-001` | Python REST API must produce equivalent results to Java service for same inputs | Behavioral equivalence | Dual-run parity tests |
| `COMP-002` | Data model must support same relationships (Owner→Pet→Visit, Vet→Specialty) | Domain model equivalence | Schema comparison, integration tests |

## Data migration needs

| Data area | Migration needed | Notes | Risk |
|---|---|---|---|
| Petclinic domain data (owners, pets, vets, visits, specialties) | YES | Existing H2/Java data must be representable in SQLite/SQLAlchemy | Medium — SQL dialect differences |
| Schema definitions | YES | JPA entities → SQLAlchemy models; ensure cascade, relationships, constraints | Medium — ORM paradigm differences |
| Initial seed/reference data | YES | Petclinic init SQL scripts must be ported to Python | Low — data is well-defined |

## Deployment constraints

| Constraint ID | Description | Environment | Impact |
|---|---|---|---|
| `DEP-001` | Docker container with uvicorn serving FastAPI | All environments | Standard containerized deployment |
| `DEP-002` | Java backend continues running alongside Python during hybrid phase | Dev, staging | Both services must be deployable together |
| `DEP-003` | Port management for two services (Java Jetty + Python Uvicorn) | Dev, staging | Avoid port conflicts |

## Testing expectations

| Expectation ID | Description | Required level | Notes |
|---|---|---|---|
| `TEST-001` | Full dual-run parity tests: same test scenarios run against Java (existing) and Python (new) backends | functional | Q-013 decision |
| `TEST-002` | Python unit tests for individual components | unit | Standard pytest |
| `TEST-003` | Python integration tests for data access layer | integration | With test SQLite DB |
| `TEST-004` | Python API integration tests via FastAPI TestClient | integration | HTTP-level testing |

## Functional parity expectations

| Parity ID | Behavior to preserve | Original access path | Modernized access path expectation | Priority |
|---|---|---|---|---|
| `PAR-001` | Owner CRUD (create, read, update, list, search by last name) | Java Controller → Service → Repository | FastAPI endpoint → Service → SQLAlchemy | Critical |
| `PAR-002` | Pet CRUD (create, read, update, list by owner) | Java Controller → Service → Repository | FastAPI endpoint → Service → SQLAlchemy | Critical |
| `PAR-003` | Vet list (read, with specialties) | Java Controller → Service → Repository (cached) | FastAPI endpoint → Service → SQLAlchemy (cached) | Critical |
| `PAR-004` | Visit CRUD (create, read, list by pet) | Java Controller → Service → Repository | FastAPI endpoint → Service → SQLAlchemy | Critical |
| `PAR-005` | PetType management (list, create) | Java Controller → Service → Repository | FastAPI endpoint → Service → SQLAlchemy | High |
| `PAR-006` | Specialty mapping (vets → specialties many-to-many) | Java Entity mapping | SQLAlchemy relationship mapping | High |

## Rollback expectations

| Rollback ID | Expectation | Trigger | Recovery objective |
|---|---|---|---|
| `RB-001` | TBD — not yet decided | N/A | N/A |

## Key decisions already made

| Decision ID | Decision | Source | Impact |
|---|---|---|---|
| `DEC-001` | Migrate to Python/FastAPI | User (Q-001, Q-002) | Foundational technology choice |
| `DEC-002` | Hybrid/monolith-first architecture | User (Q-003) | Both backends coexist |
| `DEC-003` | Full functional parity | User (Q-007) | All features migrate |
| `DEC-004` | SQLAlchemy ORM | User (Q-014) | Data access pattern |
| `DEC-005` | Docker containerization | User (Q-008) | Deployment model |
| `DEC-006` | SQLite for dev DB | User (Q-009) | H2 equivalent |
| `DEC-007` | Standard RESTful JSON API | User (Q-015) | API design |
| `DEC-008` | In-memory caching | User (Q-016) | NFR approach |
| `DEC-009` | Full dual-run parity testing | User (Q-013) | Validation strategy |
| `DEC-010` | Python-native patterns | User (Q-019) | Architecture philosophy |
| `DEC-011` | Same team maintains both | User (Q-011) | Team structure |
| `DEC-012` | No fixed timeline | User (Q-010) | Schedule |
| `DEC-013` | Rename to petclinic-api | User (Q-012) | Project identity |
| `DEC-014` | All 3 persistence backends migrated | User (Q-004) | Scope |

## Open questions

| Question ID | Question | Owner | Blocking | Status |
|---|---|---|---|---|
| Q-005 | Hybrid architecture integration approach (side-by-side, gateway, JSP-API) | User | NO | ANSWERED (undecided) |
| Q-018 | Rollback expectations (rollback to Java, fix-forward, dual-run) | User | NO | ANSWERED (undecided) |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| questionnaire | modernization-setup | input | All setup derived from user answers |
| decisions-log | modernization-setup | input | Formalized decisions |
| assumptions-log, open-issues-log | modernization-setup | input | Risks and context |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — complete modernization setup captured |
