# Questionnaire

## Document control

| Field | Value |
|---|---|
| Artifact ID | `questionnaire` |
| Artifact path | `./discovery/questionnaire.md` |
| Phase | `Phase 1 - Intake` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `questions-log`, `user-answers` |
| Confidence | `High` |

## Purpose

Capture user questions and answers required to define the modernization setup for migrating Spring Framework Petclinic (Java) backend to Python/FastAPI.

## Scope

### In scope

- Questions and answers related to business objective, target architecture, technology choices, migration scope, constraints, and expectations
- All 19 questions asked during Phase 1 intake

### Out of scope

- Technical implementation details (Phase 2)
- Code-level analysis (Phase 2)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-Q-ALL` | questions-log | artifact | All Phase 1 questions asked to user with answers | High |
| `EV-CODE-001` | pom.xml, src/ | code | Spring Framework Petclinic project structure | High |
| `EV-CODE-002` | pyproject.toml | code | Existing FastAPI scaffold | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| ASM-001 | SQLAlchemy ORM can fully model petclinic domain | Architecturally significant | Phase 2 analysis | OPEN |
| ASM-007 | User decisions represent stakeholder intent | Misalignment risk | Phase 3 validation | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| ISS-001 | Hybrid architecture integration undecided | Medium | User | Evaluate in Phase 2 | OPEN |
| ISS-002 | Rollback strategy undecided | Medium | User | Determine approach | OPEN |

## Question log

| Question ID | Category | Question | Why it matters | Asked to | Answer | Answer date | Status | Follow-up needed |
|---|---|---|---|---|---|---|---|---|
| `Q-001` | `USER_DECISION_REQUIRED` | What is the primary business objective for migrating the Spring Petclinic backend to Python? | Defines the "why" and drives all subsequent decisions | User | Modernize tech stack | 2026-06-11 | ANSWERED | No |
| `Q-002` | `USER_DECISION_REQUIRED` | Is FastAPI the target framework (given existing pyproject.toml)? | Confirms foundational technology choice | User | FastAPI is the target | 2026-06-11 | ANSWERED | No |
| `Q-003` | `USER_DECISION_REQUIRED` | What is the expected target architecture? REST API only, full web app, or hybrid? | Determines overall architecture approach and deployment model | User | Hybrid/monolith-first (REST API + maintain JSP) | 2026-06-11 | ANSWERED | Yes — hybrid integration details TBD |
| `Q-004` | `USER_DECISION_REQUIRED` | Which persistence backends should be migrated? | Defines data layer migration scope | User | All three (JPA, JDBC, Spring Data JPA) | 2026-06-11 | ANSWERED | No |
| `Q-005` | `USER_DECISION_REQUIRED` | How will the hybrid architecture connect JSP frontend and Python backend? | Critical for deployment and integration design | User | Undecided | 2026-06-11 | ANSWERED | Yes — deferred to Phase 2 |
| `Q-006` | `USER_DECISION_REQUIRED` | What database will the Python FastAPI backend use? | Defines target data store technology | User | Keep H2 (in-memory) | 2026-06-11 | ANSWERED | Yes — H2 is Java-native, see Q-009 |
| `Q-007` | `USER_DECISION_REQUIRED` | What level of functional parity is expected? | Defines completeness of migration | User | Full parity (all features) | 2026-06-11 | ANSWERED | No |
| `Q-008` | `USER_DECISION_REQUIRED` | What is the expected deployment model? | Defines infrastructure approach | User | Containerized (Docker) | 2026-06-11 | ANSWERED | No |
| `Q-009` | `USER_DECISION_REQUIRED` | H2 is Java-native; what should be the Python equivalent? | Resolves database compatibility issue | User | SQLite (via SQLAlchemy) | 2026-06-11 | ANSWERED | Yes — needs validation in Phase 2 |
| `Q-010` | `USER_DECISION_REQUIRED` | What is the expected timeline for this migration? | Guides scheduling and milestones | User | No fixed timeline | 2026-06-11 | ANSWERED | No |
| `Q-011` | `USER_DECISION_REQUIRED` | Who will own and maintain the Python backend? | Defines team structure | User | Same team owns both | 2026-06-11 | ANSWERED | No |
| `Q-012` | `USER_DECISION_REQUIRED` | Should the project name be renamed from gitlab-pipeline-api? | Aligns project identity with purpose | User | Rename to petclinic-api | 2026-06-11 | ANSWERED | No |
| `Q-013` | `USER_DECISION_REQUIRED` | What testing expectations for the Python backend? | Defines quality and validation approach | User | Full parity testing (dual-run) | 2026-06-11 | ANSWERED | No |
| `Q-014` | `USER_DECISION_REQUIRED` | Which ORM approach for Python data access? | Defines data layer design | User | SQLAlchemy ORM | 2026-06-11 | ANSWERED | No |
| `Q-015` | `USER_DECISION_REQUIRED` | How should REST API be designed? | Defines API style | User | Standard RESTful JSON (GET/POST/PUT/DELETE) | 2026-06-11 | ANSWERED | No |
| `Q-016` | `USER_DECISION_REQUIRED` | Should caching be implemented in the Python backend? | Defines non-functional approach | User | Yes, implement caching | 2026-06-11 | ANSWERED | No |
| `Q-017` | `USER_DECISION_REQUIRED` | Are there specific business or technical constraints? | Identifies limitations | User | No specific constraints | 2026-06-11 | ANSWERED | No |
| `Q-018` | `USER_DECISION_REQUIRED` | What are the rollback expectations? | Defines risk mitigation approach | User | Undecided | 2026-06-11 | ANSWERED | Yes — deferred to Phase 2/3 |
| `Q-019` | `USER_DECISION_REQUIRED` | How to handle architectural differences between Spring and Python/FastAPI patterns? | Defines migration philosophy | User | Use Python-native patterns | 2026-06-11 | ANSWERED | No |

## Question categories

| Category | Meaning |
|---|---|
| `USER_DECISION_REQUIRED` | Must be answered by the user. |
| `CODE_ANALYSIS_REQUIRED` | Should be resolved by Phase 2. |
| `EXTERNAL_INFORMATION_REQUIRED` | Requires external information. |
| `ASSUMPTION_ACCEPTABLE` | Can continue as explicit assumption. |

## Closure readiness

| Criterion | Status | Evidence |
|---|---|---|
| Business objective clear | YES | Q-001: Modernize tech stack from Java/Spring to Python/FastAPI |
| Initial scope clear | YES | Q-004: All 3 persistence backends; Q-007: Full parity (owners, pets, vets, visits, specialties) |
| Target context clear | YES | Q-002: FastAPI; Q-003: Hybrid architecture; Q-008: Docker; Q-014: SQLAlchemy ORM |
| Constraints captured | YES | Q-017: No specific constraints |
| Functional parity expectations captured | YES | Q-007: Full parity; Q-013: Dual-run parity testing |
| User explicitly confirmed closure | NO | Awaiting user confirmation |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| questions-log | questionnaire | input | All questions and answers sourced from the questions log |
| questionnaire | target-context | input | Target context derived from user answers |
| questionnaire | modernization-setup | input | Modernization setup derived from user answers |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — all Phase 1 questions and answers captured |
