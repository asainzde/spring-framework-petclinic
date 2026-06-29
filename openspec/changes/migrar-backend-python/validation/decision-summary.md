# Decision Summary

## Document control

| Field | Value |
|---|---|
| Artifact ID | `decision-summary` |
| Artifact path | `./modernization/validation/decision-summary.md` |
| Phase | `Phase 3 - Decisions` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `decision-facilitator` |
| Source inputs | `analysis-validation`, `business-rules-validation`, `pending-questions`, `decisions-log`, `user-answers` |
| Confidence | `High` |

## Purpose

Summarize decisions made during Phase 3 (and confirmed from previous phases) and their impact on final documentation in Phase 4.

## Scope

### In scope

- All Phase 1 decisions reconfirmed
- Phase 2 proposed decisions confirmed or rejected
- New Phase 3 decisions from user validation
- Accepted candidates for Phase 4 planning
- Decisions required before final documentation

### Out of scope

- Implementation details (Phase 4)
- Technical design (Phase 4)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-DS-001` | user-answers (Phase 3) | user | Hybrid integration: Side-by-side (separate URLs) | High |
| `EV-DS-002` | user-answers (Phase 3) | user | Rollback strategy: Dual-run | High |
| `EV-DS-003` | user-answers (Phase 3) | user | Migration strategy: Strangler Fig CONFIRMED | High |
| `EV-DS-004` | user-answers (Phase 3) | user | Caching library: cachetools.TTLCache | High |
| `EV-DS-005` | user-answers (Phase 3) | user | Photo storage: Base64 in JSON | High |
| `EV-DS-006` | user-answers (Phase 3) | user | Photo max size: 1 MB (keep) | High |
| `EV-DS-007` | user-answers (Phase 3) | user | XML endpoint: Not needed, JSON only | High |
| `EV-DS-008` | user-answers (Phase 3) | user | Monitoring/AOP parity: Not needed | High |
| `EV-DS-009` | user-answers (Phase 3) | user | Pet name uniqueness: Enforce | High |
| `EV-DS-010` | user-answers (Phase 3) | user | Telephone uniqueness: Allow duplicates | High |
| `EV-DS-011` | user-answers (Phase 3) | user | Functional test baseline: 30 scenarios accepted | High |
| `EV-DS-012` | user-answers (Phase 3) | user | Phase 3 confirmed closed | High |
| `EV-DS-013` | analysis-validation | artifact | 42 findings, 14 risks, 7 candidates validated | High |
| `EV-DS-014` | business-rules-validation | artifact | 19 business rules validated; BR-014 corrected | High |
| `EV-DS-015` | decisions-log | artifact | Phase 1 + Phase 2 decisions catalog | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-DS-001` | All Phase 3 decisions remain stable for Phase 4 planning | High | Re-confirm before Phase 4 if significant time has passed | OPEN |
| `ASM-DS-002` | No additional decisions are required before Phase 4 documentation can begin | Medium | None — all decisions captured | VALIDATED |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-DS-001` | Python source package structure (petclinic_api/) not yet defined | Low | Agent | Define during Phase 4 | OPEN |
| `ISS-DS-002` | Photo test files not yet prepared for parity testing | Low | Agent | Create during Phase 4 | OPEN |

## Decisions

### Phase 1 decisions (reconfirmed)

| Decision ID | Decision | Category | Made by | Date | Status | Impacted artifacts |
|---|---|---|---|---|---|---|
| `DEC-001` | Migrate Spring Petclinic Java backend to Python/FastAPI | Business objective | User | 2026-06-11 | ACTIVE | All Phase 4 artifacts |
| `DEC-002` | Use FastAPI as the target web framework | Technology | User | 2026-06-11 | ACTIVE | modernization-plan, architecture-impact, api-contract |
| `DEC-003` | Hybrid architecture: REST API first + maintain existing JSP | Architecture | User | 2026-06-11 | SUPERSEDED by DEC-018 | modernization-plan, architecture-impact |
| `DEC-004` | Migrate all three persistence backends (JPA, JDBC, Spring Data JPA) | Scope | User | 2026-06-11 | ACTIVE | modernization-plan, epics-and-tasks |
| `DEC-005` | Use H2 in-memory database for Java development | Database | User | 2026-06-11 | ACTIVE | modernization-plan |
| `DEC-006` | Full functional parity (owners, pets, vets, visits, specialties) | Scope | User | 2026-06-11 | ACTIVE | functional-parity-tests, business-rules-catalog |
| `DEC-007` | Containerized deployment (Docker) | Deployment | User | 2026-06-11 | ACTIVE | architecture-impact, implementation-sequence |
| `DEC-008` | Use SQLite via SQLAlchemy as H2 equivalent for Python dev | Database | User | 2026-06-11 | ACTIVE | modernization-plan, epics-and-tasks |
| `DEC-009` | No fixed timeline; relaxed schedule | Timeline | User | 2026-06-11 | ACTIVE | execution-roadmap |
| `DEC-010` | Same team maintains both Java and Python during transition | Team | User | 2026-06-11 | ACTIVE | modernization-plan |
| `DEC-011` | Rename project from gitlab-pipeline-api to petclinic-api | Project setup | User | 2026-06-11 | ACTIVE | epics-and-tasks |
| `DEC-012` | Full parity testing: dual-run tests against Java and Python | Testing | User | 2026-06-11 | ACTIVE | functional-parity-tests, testing-strategy |
| `DEC-013` | Use SQLAlchemy ORM for data access | Technology | User | 2026-06-11 | ACTIVE | modernization-plan, architecture-impact |
| `DEC-014` | Standard RESTful JSON API design (GET/POST/PUT/DELETE) | API design | User | 2026-06-11 | ACTIVE | api-contract |
| `DEC-015` | Implement caching in Python backend | Technology | User | 2026-06-11 | SUPERSEDED by DEC-019 | modernization-plan |
| `DEC-016` | No specific business/technical constraints | Constraints | User | 2026-06-11 | ACTIVE | modernization-plan |
| `DEC-017` | Use Python-native patterns (not replicate Spring idioms) | Architecture | User | 2026-06-11 | ACTIVE | modernization-plan, architecture-impact |

### Phase 2 proposed decisions (reconfirmed or superseded)

| Decision ID | Decision | Category | Made by | Date | Status | Supersedes | Impacted artifacts |
|---|---|---|---|---|---|---|---|
| `DEC-018` | Strangler Fig (API-first) incremental migration | Architecture | User (Phase 3 confirmation) | 2026-06-11 | ACTIVE | DEC-003 | modernization-plan, architecture-impact, implementation-sequence |
| `DEC-019` | Use cachetools.TTLCache for Python caching | Technology | User (Phase 3 confirmation) | 2026-06-11 | ACTIVE | DEC-015 | modernization-plan |
| `DEC-020` | Store pet photos as Base64 in JSON | Technology | User (Phase 3 confirmation) | 2026-06-11 | ACTIVE | — | api-contract, modernization-plan, epics-and-tasks |

### Phase 3 new decisions

| Decision ID | Decision | Category | Options considered | Rationale | Made by | Date | Status | Impacted artifacts |
|---|---|---|---|---|---|---|---|---|
| `DEC-021` | Hybrid integration: Side-by-side (separate URLs) | Architecture | Side-by-side, API Gateway, JSP-to-AJAX | Simplest approach, no frontend changes required, both backends independent | User | 2026-06-11 | ACTIVE | architecture-impact, implementation-sequence, modernization-plan |
| `DEC-022` | Rollback: Dual-run (both backends available) | Risk/Execution | Dual-run, Fix-forward, Feature flags | Safest approach for strangler fig; Java backend stays running during transition | User | 2026-06-11 | ACTIVE | rollback-strategy, implementation-sequence |
| `DEC-023` | Pet name uniqueness: Enforce (case-insensitive) | Business rule | Enforce, Allow duplicates | User confirmed enforcement; add SQLAlchemy unique constraint on (owner_id, name) | User | 2026-06-11 | ACTIVE | business-rules-catalog, modernization-plan |
| `DEC-024` | Telephone uniqueness: Allow duplicates | Business rule | Enforce, Allow duplicates | No business requirement for unique telephones; align with current behavior | User | 2026-06-11 | ACTIVE | business-rules-catalog |
| `DEC-025` | XML endpoint for vets: Drop — JSON only | Scope | Keep XML, Drop XML | REST API returns JSON only; XML views deprecated | User | 2026-06-11 | ACTIVE | api-contract, functional-parity-tests |
| `DEC-026` | Monitoring/AOP parity: Not needed | Observability | Implement, Skip | CallMonitoringAspect equivalent not required in Python backend | User | 2026-06-11 | ACTIVE | architecture-impact |
| `DEC-027` | Photo max size: Keep 1 MB | Business rule | 500 KB, 1 MB, 5 MB | Maintain parity with original Java limit | User | 2026-06-11 | ACTIVE | business-rules-catalog, api-contract |
| `DEC-028` | Accept 30 functional scenarios as parity test baseline | Testing | Accept, Accept with modifications, Review | User accepted all 30 FTB scenarios as the validation baseline | User | 2026-06-11 | ACTIVE | functional-parity-tests, testing-strategy |

### Summary by category

| Category | Decisions made | Decisions deferred |
|---|---|---|
| Architecture | 4 (DEC-003→018, DEC-021, DEC-017, DEC-026) | None |
| Technology | 4 (DEC-002, DEC-013, DEC-019, DEC-020) | None |
| Scope | 3 (DEC-004, DEC-006, DEC-025) | None |
| Database | 2 (DEC-005, DEC-008) | None |
| Business rules | 3 (DEC-023, DEC-024, DEC-027) | None |
| Testing | 2 (DEC-012, DEC-028) | None |
| Deployment | 1 (DEC-007) | None |
| Risk/Execution | 1 (DEC-022) | None |
| Team/Timeline | 2 (DEC-009, DEC-010) | None |
| Project setup | 1 (DEC-011) | None |
| Constraints | 1 (DEC-016) | None |

## Decisions required before final docs

| Decision need ID | Needed decision | Why required | Blocking artifacts | Status |
|---|---|---|---|---|
| — | No additional decisions are required before Phase 4 documentation can begin | All Phase 1, 2, and 3 decisions have been made | None | RESOLVED |

## Accepted candidates for Phase 4

| Candidate ID | Accepted scope | Constraints | Decision ID |
|---|---|---|---|
| `MC-001` | Strangler Fig (API-first) incremental migration | Side-by-side deployment (separate URLs); JSP unchanged on Java | DEC-018 |
| `MC-003` | Database-first (SQLAlchemy models first) | SQLite for dev; SQLAlchemy ORM; enforce BR-014 (pet name uniqueness) | DEC-013, DEC-023 |
| `MC-004` | API-first (endpoints first) — complementary later stage | Standard RESTful JSON; Base64 photos; JSON only (no XML) | DEC-014, DEC-020, DEC-025 |
| `MC-005` | Dual-run parity test harness | 30 accepted scenarios (FTB-001 to FTB-030 except FTB-023); compare Java vs Python | DEC-012, DEC-028 |
| `MC-006` | Photo as Base64 in JSON | JPEG/PNG only; max 1 MB | DEC-020, DEC-027 |

### Rejected candidates

| Candidate ID | Reason | Decision ID |
|---|---|---|
| `MC-002` | Big Bang rejected in favor of incremental strangler fig | DEC-018 |
| `MC-007` | Multipart file upload rejected in favor of Base64 | DEC-020 |

## Decisions deferred

| Deferred decision | Area | Reason | Expected resolution phase |
|---|---|---|---|
| Production database (beyond SQLite/dev) | Data | Not in scope; H2/SQLite sufficient for dev parity | Future initiative |
| Python CI/CD pipeline | CI/CD | Not in scope; existing Java CI continues | Future initiative |
| Frontend framework migration (JSP replacement) | UI | Explicitly out of scope (hybrid approach keeps JSP) | Future initiative |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| analysis-validation | decision-summary | input | Validated findings, risks, candidates inform decisions |
| business-rules-validation | decision-summary | input | Validated business rules inform decision records |
| pending-questions | decision-summary | input | All questions resolved, no blocking questions |
| decisions-log | decision-summary | input | Cross-phase decision register |
| user-answers (Phase 3) | decision-summary | decision | All Phase 3 decision inputs documented |
| decision-summary | architecture-impact | unlocks | Architecture decisions feed into impact analysis |
| decision-summary | business-rules-catalog | unlocks | Validated rules feed into catalog |
| decision-summary | modernization-plan | unlocks | All decisions drive the migration plan |
| decision-summary | epics-and-tasks | unlocks | Scope decisions define implementation epics |
| decision-summary | api-contract | unlocks | API decisions (JSON, Base64, no XML) define contract |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `decision-facilitator` | Initial draft — 28 decisions documented (17 Phase 1, 3 Phase 2, 8 Phase 3); 5 candidates accepted for Phase 4 |
