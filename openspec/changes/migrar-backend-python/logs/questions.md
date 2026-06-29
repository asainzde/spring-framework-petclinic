# Questions Log

## Document control

| Field | Value |
|---|---|
| Artifact ID | `questions-log` |
| Artifact path | `./logs/questions.md` |
| Phase | `Cross-phase` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `user-answers`, `AGENTS.md`, `pom.xml`, `pyproject.toml`, `src/` |
| Confidence | `High` |

## Purpose

Track questions asked to the user and their answers during Phase 1 (Intake) of the modernization of the Spring Framework Petclinic backend to Python/FastAPI.

## Scope

### In scope

- All questions asked to the user during Phase 1 intake
- Answers provided by the user for each question
- Status tracking (ANSWERED, OPEN, SUPERSEDED)

### Out of scope

- Technical analysis questions (Phase 2)
- Implementation details (Phase 4)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-HIST-001` | question-tool responses | user | All user answers to Phase 1 questions | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-001` | User-provided answers reflect current business intent | Misalignment if intent changes | Re-validate at Phase 3 | ACCEPTED |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-001` | Architecture decision for hybrid deployment (side-by-side vs. gateway vs. JSP-API) is undecided | Medium | User | Evaluate and decide in Phase 2 | OPEN |

## Questions

| Question ID | Phase | Category | Question | Rationale | Asked by | Asked to | Date asked | Answer | Date answered | Status | Related artifact |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `Q-001` | Phase 1 | `USER_DECISION_REQUIRED` | What is the primary business objective for migrating the Spring Petclinic backend to Python? | Define the "why" for the migration | Agent | User | 2026-06-11 | Modernize tech stack | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-002` | Phase 1 | `USER_DECISION_REQUIRED` | Is FastAPI the target framework (given existing pyproject.toml)? | Confirm target technology | Agent | User | 2026-06-11 | FastAPI is the target | 2026-06-11 | ANSWERED | questionnaire, tech-inventory |
| `Q-003` | Phase 1 | `USER_DECISION_REQUIRED` | What is the expected target architecture? REST API only, full web app, or hybrid? | Understand architecture direction | Agent | User | 2026-06-11 | Hybrid/monolith-first (REST API + maintain JSP) | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-004` | Phase 1 | `USER_DECISION_REQUIRED` | Which persistence backends should be migrated? | Scope the data layer migration | Agent | User | 2026-06-11 | All three (JPA, JDBC, Spring Data JPA) | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-005` | Phase 1 | `USER_DECISION_REQUIRED` | How will the hybrid architecture connect JSP frontend and Python backend? | Define integration strategy | Agent | User | 2026-06-11 | Undecided | 2026-06-11 | ANSWERED | open-issues-log |
| `Q-006` | Phase 1 | `USER_DECISION_REQUIRED` | What database will the Python FastAPI backend use? | Define target data store | Agent | User | 2026-06-11 | Keep H2 (in-memory) | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-007` | Phase 1 | `USER_DECISION_REQUIRED` | What level of functional parity is expected? Full parity or MVP? | Define migration scope | Agent | User | 2026-06-11 | Full parity (all features: owners, pets, vets, visits, specialties) | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-008` | Phase 1 | `USER_DECISION_REQUIRED` | What is the expected deployment model? | Understand target infrastructure | Agent | User | 2026-06-11 | Containerized (Docker) | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-009` | Phase 1 | `USER_DECISION_REQUIRED` | H2 is Java-native; what should be the Python equivalent? | Resolve DB compatibility | Agent | User | 2026-06-11 | SQLite (via SQLAlchemy) | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-010` | Phase 1 | `USER_DECISION_REQUIRED` | What is the expected timeline for this migration? | Understand scheduling | Agent | User | 2026-06-11 | No fixed timeline | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-011` | Phase 1 | `USER_DECISION_REQUIRED` | Who will own and maintain the Python backend? | Define team structure | Agent | User | 2026-06-11 | Same team owns both | 2026-06-11 | ANSWERED | questionnaire |
| `Q-012` | Phase 1 | `USER_DECISION_REQUIRED` | Should the project name be renamed from gitlab-pipeline-api? | Align with actual project | Agent | User | 2026-06-11 | Rename to petclinic-api | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-013` | Phase 1 | `USER_DECISION_REQUIRED` | What testing expectations for the Python backend? | Define quality approach | Agent | User | 2026-06-11 | Full parity testing (dual-run against Java and Python) | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-014` | Phase 1 | `USER_DECISION_REQUIRED` | Which ORM approach for Python data access? | Define data layer pattern | Agent | User | 2026-06-11 | SQLAlchemy ORM | 2026-06-11 | ANSWERED | questionnaire, tech-inventory |
| `Q-015` | Phase 1 | `USER_DECISION_REQUIRED` | How should REST API be designed? | Define API style guidelines | Agent | User | 2026-06-11 | Standard RESTful design (GET/POST/PUT/DELETE for entities) | 2026-06-11 | ANSWERED | questionnaire |
| `Q-016` | Phase 1 | `USER_DECISION_REQUIRED` | Should caching be implemented in the Python backend? | Define non-functional approach | Agent | User | 2026-06-11 | Yes, implement caching | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |
| `Q-017` | Phase 1 | `USER_DECISION_REQUIRED` | Are there specific business or technical constraints? | Identify blockers or limitations | Agent | User | 2026-06-11 | No specific constraints | 2026-06-11 | ANSWERED | modernization-setup |
| `Q-018` | Phase 1 | `USER_DECISION_REQUIRED` | What are the rollback expectations? | Define risk mitigation | Agent | User | 2026-06-11 | Undecided | 2026-06-11 | ANSWERED | open-issues-log |
| `Q-019` | Phase 1 | `USER_DECISION_REQUIRED` | How to handle architectural differences between Spring and Python/FastAPI patterns? | Define migration philosophy | Agent | User | 2026-06-11 | Use Python-native patterns | 2026-06-11 | ANSWERED | questionnaire, modernization-setup |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| Q-001 to Q-019 | questionnaire, modernization-setup, tech-inventory | input | User answers inform discovery artifacts |
| Q-005 | open-issues-log | unresolved | Hybrid architecture decision deferred |
| Q-018 | open-issues-log | unresolved | Rollback strategy deferred |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — all Phase 1 questions captured |
