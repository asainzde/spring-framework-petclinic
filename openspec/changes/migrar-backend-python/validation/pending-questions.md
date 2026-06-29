# Pending Questions

## Document control

| Field | Value |
|---|---|
| Artifact ID | `pending-questions` |
| Artifact path | `./modernization/validation/pending-questions.md` |
| Phase | `Phase 3 - Decisions` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `decision-facilitator` |
| Source inputs | `analysis-validation`, `business-rules-validation`, `questions-log`, `open-issues-log`, `user-answers` |
| Confidence | `High` |

## Purpose

Track questions that remain open after analysis validation. All questions from Phases 1 and 2 have been answered and resolved during Phase 3.

## Scope

### In scope

- All questions from the questions-log and open-issues-log
- Status tracking of each question through Phase 3

### Out of scope

- Implementation-level questions (Phase 4)
- Technical design decisions

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-PQ-001` | questions-log | artifact | All 19 Phase 1 questions with answers | High |
| `EV-PQ-002` | open-issues-log | artifact | 6 open issues tracked across phases | High |
| `EV-PQ-003` | user-answers (Phase 3) | user | All Phase 3 validation questions answered | High |
| `EV-PQ-004` | analysis-validation | artifact | Findings, risks, candidates validated | High |
| `EV-PQ-005` | business-rules-validation | artifact | All business rules validated or corrected | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-PQ-001` | No further questions will arise before Phase 4 implementation | Medium | Re-open if new questions emerge during planning | OPEN |
| `ASM-PQ-002` | All user decisions made in Phase 3 remain stable for Phase 4 planning | High | Re-confirm if significant time passes before Phase 4 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-PQ-001` | Python source directory structure not yet defined | Low | Agent | Define petclinic_api/ package structure in Phase 4 | OPEN |
| `ISS-PQ-002` | Photo test files (valid JPEG, PNG, oversized, invalid type) not yet prepared | Low | Agent | Create test image files for parity testing | OPEN |

## Pending questions

| Question ID | Source phase | Category | Question | Blocking | Owner | Needed for | Status | Resolution |
|---|---|---|---|---|---|---|---|---|
| `Q-001` | Phase 1 | USER_DECISION_REQUIRED | What is the primary business objective for migrating the Spring Petclinic backend to Python? | NO | User | Business objective | ANSWERED | Modernize tech stack from Java/Spring to Python/FastAPI |
| `Q-002` | Phase 1 | USER_DECISION_REQUIRED | Is FastAPI the target framework? | NO | User | Technology choice | ANSWERED | FastAPI is the target |
| `Q-003` | Phase 1 | USER_DECISION_REQUIRED | What is the expected target architecture? | NO | User | Architecture | ANSWERED | Hybrid/monolith-first (REST API + maintain JSP) |
| `Q-004` | Phase 1 | USER_DECISION_REQUIRED | Which persistence backends should be migrated? | NO | User | Scope | ANSWERED | All three (JPA, JDBC, Spring Data JPA) |
| `Q-005` | Phase 1 | USER_DECISION_REQUIRED | How will the hybrid architecture connect JSP frontend and Python backend? | NO | User | Architecture | ANSWERED | Side-by-side (separate URLs) — resolved in Phase 3 |
| `Q-006` | Phase 1 | USER_DECISION_REQUIRED | What database will the Python FastAPI backend use? | NO | User | Technology | ANSWERED | H2 kept for Java; SQLite via SQLAlchemy for Python (dev) |
| `Q-007` | Phase 1 | USER_DECISION_REQUIRED | What level of functional parity is expected? | NO | User | Scope | ANSWERED | Full parity (all features) |
| `Q-008` | Phase 1 | USER_DECISION_REQUIRED | What is the expected deployment model? | NO | User | Deployment | ANSWERED | Containerized (Docker) |
| `Q-009` | Phase 1 | USER_DECISION_REQUIRED | H2 is Java-native; what should be the Python equivalent? | NO | User | Technology | ANSWERED | SQLite (via SQLAlchemy) |
| `Q-010` | Phase 1 | USER_DECISION_REQUIRED | What is the expected timeline for this migration? | NO | User | Schedule | ANSWERED | No fixed timeline |
| `Q-011` | Phase 1 | USER_DECISION_REQUIRED | Who will own and maintain the Python backend? | NO | User | Team | ANSWERED | Same team owns both |
| `Q-012` | Phase 1 | USER_DECISION_REQUIRED | Should the project name be renamed from gitlab-pipeline-api? | NO | User | Project setup | ANSWERED | Rename to petclinic-api |
| `Q-013` | Phase 1 | USER_DECISION_REQUIRED | What testing expectations for the Python backend? | NO | User | Testing | ANSWERED | Full parity testing (dual-run) |
| `Q-014` | Phase 1 | USER_DECISION_REQUIRED | Which ORM approach for Python data access? | NO | User | Technology | ANSWERED | SQLAlchemy ORM |
| `Q-015` | Phase 1 | USER_DECISION_REQUIRED | How should REST API be designed? | NO | User | API design | ANSWERED | Standard RESTful JSON (GET/POST/PUT/DELETE) |
| `Q-016` | Phase 1 | USER_DECISION_REQUIRED | Should caching be implemented in the Python backend? | NO | User | Technology | ANSWERED | Yes, implement caching (cachetools.TTLCache) |
| `Q-017` | Phase 1 | USER_DECISION_REQUIRED | Are there specific business or technical constraints? | NO | User | Constraints | ANSWERED | No specific constraints |
| `Q-018` | Phase 1 | USER_DECISION_REQUIRED | What are the rollback expectations? | NO | User | Rollback | ANSWERED | Dual-run (both backends available) — resolved in Phase 3 |
| `Q-019` | Phase 1 | USER_DECISION_REQUIRED | How to handle architectural differences between Spring and Python/FastAPI patterns? | NO | User | Philosophy | ANSWERED | Use Python-native patterns |

### Phase 3 questions resolved

| Question ID | Source phase | Category | Question | Blocking | Owner | Needed for | Status | Resolution |
|---|---|---|---|---|---|---|---|---|
| `PQ-001` | Phase 3 | USER_DECISION_REQUIRED | Hybrid integration approach (side-by-side, gateway, JSP-to-API)? | NO | User | Deployment architecture | ANSWERED | Side-by-side (separate URLs) |
| `PQ-002` | Phase 3 | USER_DECISION_REQUIRED | Rollback strategy (dual-run, fix-forward, feature flags)? | NO | User | Execution risk | ANSWERED | Dual-run (both backends available) |
| `PQ-003` | Phase 3 | USER_DECISION_REQUIRED | Migration strategy confirmation (Strangler Fig vs Big Bang)? | NO | User | Migration approach | ANSWERED | Strangler Fig (API-first) CONFIRMED |
| `PQ-004` | Phase 3 | USER_DECISION_REQUIRED | Pet name uniqueness — enforce or allow duplicates? | NO | User | Business rule | ANSWERED | Enforce uniqueness (case-insensitive) |
| `PQ-005` | Phase 3 | USER_DECISION_REQUIRED | Telephone uniqueness — enforce or allow duplicates? | NO | User | Business rule | ANSWERED | Allow duplicates (no constraint) |
| `PQ-006` | Phase 3 | USER_DECISION_REQUIRED | Photo storage strategy (Base64, Multipart, or defer)? | NO | User | API design | ANSWERED | Base64 in JSON |
| `PQ-007` | Phase 3 | USER_DECISION_REQUIRED | Caching library (cachetools.TTLCache, Redis, or none)? | NO | User | Technology | ANSWERED | cachetools.TTLCache |
| `PQ-008` | Phase 3 | USER_DECISION_REQUIRED | XML endpoint for vets — keep or drop? | NO | User | Scope | ANSWERED | Drop XML — JSON only |
| `PQ-009` | Phase 3 | USER_DECISION_REQUIRED | Monitoring/AOP parity (CallMonitoringAspect equivalent)? | NO | User | Monitoring | ANSWERED | Not needed |
| `PQ-010` | Phase 3 | USER_DECISION_REQUIRED | Photo max file size (keep 1 MB, increase, or decrease)? | NO | User | Validation | ANSWERED | Keep 1 MB limit |
| `PQ-011` | Phase 3 | USER_DECISION_REQUIRED | Accept 30 functional test scenarios as parity baseline? | NO | User | Testing | ANSWERED | Accepted all 30 scenarios |

## Blocking questions summary

| Question ID | Blocks | Consequence if unresolved | Recommended action |
|---|---|---|---|
| — | — | No blocking questions remain. All decisions have been made. | Proceed to Phase 4 planning. |

**No blocking questions remain.** All questions from Phases 1, 2, and 3 have been answered by the user. Phase 3 has been explicitly confirmed as closed.

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| questions-log | pending-questions | input | All 19 Phase 1 questions tracked to resolution |
| open-issues-log | pending-questions | input | All 6 open issues tracked; 5 resolved, 1 deferred |
| analysis-validation | pending-questions | input | Validated findings inform question closure |
| business-rules-validation | pending-questions | input | Validated rules inform question closure |
| user-answers (Phase 3) | pending-questions | decision | All Phase 3 questions answered |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `decision-facilitator` | Initial draft — all 19 Phase 1 questions and 11 Phase 3 questions tracked; zero blocking questions remaining |
