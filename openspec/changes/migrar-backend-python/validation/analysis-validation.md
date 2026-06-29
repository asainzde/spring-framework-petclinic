# Analysis Validation

## Document control

| Field | Value |
|---|---|
| Artifact ID | `analysis-validation` |
| Artifact path | `./modernization/validation/analysis-validation.md` |
| Phase | `Phase 3 - Decisions` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `decision-facilitator` |
| Source inputs | `findings`, `feasibility-report`, `risk-register`, `impacted-components`, `modernization-candidates`, `readiness-score`, `user-answers`, `functional-flows`, `coverage-baseline`, `functional-test-baseline` |
| Confidence | `High` |

## Purpose

Validate Phase 2 analysis findings, risks, and modernization candidates with the user. Record corrections, rejections, deferrals and decisions.

## Scope

### In scope

- Validation of 42 findings from Phase 2 code analysis
- Validation of 14 risks from the risk register
- Validation of 7 modernization candidates
- User confirmation of hybrid integration, rollback strategy, caching library, photo storage, and other technical decisions

### Out of scope

- Business rule validation (handled in `business-rules-validation`)
- Pending questions (handled in `pending-questions`)
- Implementation plan (Phase 4)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-AV-001` | user-answers (Phase 3) | user | Hybrid integration: Side-by-side (separate URLs) | High |
| `EV-AV-002` | user-answers (Phase 3) | user | Rollback strategy: Dual-run | High |
| `EV-AV-003` | user-answers (Phase 3) | user | Migration strategy: Strangler Fig CONFIRMED | High |
| `EV-AV-004` | user-answers (Phase 3) | user | Caching library: cachetools.TTLCache CONFIRMED | High |
| `EV-AV-005` | user-answers (Phase 3) | user | Photo storage: Base64 in JSON CONFIRMED | High |
| `EV-AV-006` | user-answers (Phase 3) | user | Photo max size: 1 MB (keep) | High |
| `EV-AV-007` | user-answers (Phase 3) | user | XML endpoint for vets: Not needed, JSON only | High |
| `EV-AV-008` | user-answers (Phase 3) | user | Monitoring/AOP parity: Not needed | High |
| `EV-AV-009` | user-answers (Phase 3) | user | Pet name uniqueness: Enforce in Python backend | High |
| `EV-AV-010` | user-answers (Phase 3) | user | Telephone uniqueness: Allow duplicates | High |
| `EV-AV-011` | user-answers (Phase 3) | user | Functional test baseline: 30 scenarios accepted | High |
| `EV-AV-012` | user-answers (Phase 3) | user | Phase 3 close explicitly confirmed | High |
| `EV-AV-013` | findings.md | analysis | 42 technical and functional findings from code analysis | High |
| `EV-AV-014` | feasibility-report.md | analysis | Feasibility dimensions, blockers, recommendations | High |
| `EV-AV-015` | risk-register.md | analysis | 14 risks documented | High |
| `EV-AV-016` | modernization-candidates.md | analysis | 7 candidates proposed | High |
| `EV-AV-017` | readiness-score.md | analysis | Overall score: 3.6/5 | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-AV-001` | All user decisions from Phase 3 remain valid for Phase 4 planning | High | Re-confirm before Phase 4 implementation | OPEN |
| `ASM-AV-002` | The 30 functional test scenarios (FTB-001 to FTB-030) provide adequate parity validation coverage | High | Validate during dual-run test execution | OPEN |
| `ASM-AV-003` | Python cachetools.TTLCache behavior matches Caffeine default behavior sufficiently for parity | Medium | Test cache behavior during implementation | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-AV-001` | Python source directory structure not yet defined | Low | Agent | Define petclinic_api/ package structure in Phase 4 | OPEN |
| `ISS-AV-002` | Photo test files (valid JPEG, PNG, oversized, invalid type) not yet prepared | Low | Agent | Create test image files for parity testing | OPEN |

## Findings validation

| Finding ID | Summary | Validation status | User feedback | Decision ID | Follow-up action |
|---|---|---|---|---|---|
| `FND-001` | Classic 3-layer monolith, straightforward FastAPI mapping | VALIDATED | No corrections | DEC-018 (Strangler Fig) | None |
| `FND-002` | Service layer thin facade with 9 methods | VALIDATED | No corrections | — | None |
| `FND-003` | Three parallel repository implementations with subtle differences | VALIDATED | No corrections | — | Consolidate into single SQLAlchemy ORM |
| `FND-004` | Profile-based bean selection | VALIDATED | SQLAlchemy replaces all | — | None |
| `FND-005` | Spring Framework 7.0.6 with XML config | VALIDATED | No corrections | — | None |
| `FND-006` | Jackson 3.1.1 JSON serialization | VALIDATED | No corrections | — | None |
| `FND-007` | Hibernate 7.3.0.Final with JPA | VALIDATED | No corrections | — | None |
| `FND-008` | Caffeine cache 3.2.3 for @Cacheable("vets") | VALIDATED | cachetools.TTLCache confirmed | DEC-019 | Implement caching in Python |
| `FND-009` | Hibernate Validator 9.1.0 for Bean Validation | VALIDATED | Pydantic replaces it | — | None |
| `FND-010` | No authentication or authorization | VALIDATED | No security concerns | — | None |
| `FND-011` | 84 tests pass, 0 failures | VALIDATED | No corrections | — | Parity test baseline |
| `FND-012` | 82.2% line, 71.6% branch coverage | VALIDATED | No corrections | — | Monitor uncovered branches |
| `FND-013` | Service tests run against real H2; controller tests use Mockito | VALIDATED | No corrections | — | Dual-run test design reference |
| `FND-014` | Owner search: LIKE prefix match | VALIDATED | No corrections | — | Include in parity tests |
| `FND-015` | Empty lastName returns ALL owners | VALIDATED | No corrections | — | Include in parity tests |
| `FND-016` | Single search result auto-redirects | VALIDATED | No corrections | — | Include in parity tests |
| `FND-017` | Zero results returns form with `notFound` error | VALIDATED | No corrections | — | Include in parity tests (REST equivalent) |
| `FND-018` | Pet visits sorted by date descending | VALIDATED | No corrections | — | Include in parity tests |
| `FND-019` | Owner pets sorted alphabetically, case-insensitive | VALIDATED | No corrections | — | Include in parity tests |
| `FND-020` | Vet specialties sorted alphabetically, case-insensitive | VALIDATED | No corrections | — | Include in parity tests |
| `FND-021` | Visit.date defaults to LocalDate.now() | VALIDATED | No corrections | — | Include in parity tests |
| `FND-022` | Photo upload: JPEG/PNG only, max 1 MB | VALIDATED | Keep 1 MB limit | DEC-020 | Implement validation in Python |
| `FND-023` | Owner telephone: @Digits(integer=10, fraction=0) | VALIDATED | No uniqueness required | EV-AV-010 | Pydantic validation |
| `FND-024` | Pet has photo (BLOB) and photoContentType fields | VALIDATED | Base64 in JSON confirmed | DEC-020 | Implement Base64 storage |
| `FND-025` | 7 tables with normalized schema | VALIDATED | No corrections | — | SQLAlchemy models |
| `FND-026` | Cascade from Owner to Pets to Visits (CascadeType.ALL) | VALIDATED | No corrections | — | SQLAlchemy cascade config |
| `FND-027` | EAGER fetch on Pet.visits and Vet.specialties | VALIDATED | No corrections | — | SQLAlchemy loading strategy |
| `FND-028` | ID generation: GenerationType.IDENTITY | VALIDATED | No corrections | — | SQLAlchemy autoincrement=True |
| `FND-029` | JPA repository uses LEFT JOIN FETCH for owner.pets | VALIDATED | No corrections | — | SQLAlchemy relationship loading |
| `FND-030` | JDBC uses 3 separate SQL queries + custom result mapping | VALIDATED | No corrections | — | Covered by SQLAlchemy ORM |
| `FND-031` | Spring profiles select repository layer; jpa is default | VALIDATED | No profile mechanism needed | — | None |
| `FND-032` | CaffeineCacheManager with caches "default" and "vets" | VALIDATED | cachetools.TTLCache confirmed | DEC-019 | Implement vets cache |
| `FND-033` | Exception handling: SimpleMappingExceptionResolver | VALIDATED | JSON error responses instead | — | FastAPI exception handlers |
| `FND-034` | Multipart config: max 1 MB per file, max 2 MB per request | VALIDATED | Base64 approach eliminates multipart need | DEC-020 | Implement size validation |
| `FND-035` | Vets endpoint returns JSON, XML, and HTML views | VALIDATED | JSON only — no XML needed | EV-AV-007 | JSON-only vets endpoint |
| `FND-036` | PetValidator validates name, type, birthDate | VALIDATED | No corrections | — | Pydantic validators |
| `FND-037` | @InitBinder prevents id field binding | VALIDATED | Pydantic read-only fields | — | Security pattern |
| `FND-038` | Visit is insert-only (no update) | VALIDATED | No corrections | — | REST API: POST only for visits |
| `FND-039` | Seed data: 10 owners, 13 pets, 6 vets, 4 visits | VALIDATED | No corrections | — | Port to Python fixtures |
| `FND-040` | Test naming convention: `**/*Tests.java` | VALIDATED | No impact on migration | — | None |
| `FND-041` | CallMonitoringAspect for JMX monitoring | VALIDATED | Not needed | EV-AV-008 | Skip in Python |
| `FND-042` | WebJars: Bootstrap, Font Awesome, Flatpickr | VALIDATED | No impact on migration | — | None |

## Risk validation

| Risk ID | User position | Accepted level | Decision ID | Notes |
|---|---|---|---|---|
| `RSK-001` | Mitigate | Medium | DEC-018 | Repository consolidation risk mitigated by dual-run parity testing and incremental strangler fig approach |
| `RSK-002` | Mitigate | Medium | DEC-008, EV-AV-001 | SQLite/H2 dialect differences mitigated by SQLAlchemy abstraction |
| `RSK-003` | Mitigate | Medium | DEC-020 | Photo complexity mitigated by Base64 approach. User confirmed JPEG/PNG only, 1 MB max |
| `RSK-004` | Mitigate | Low | EV-AV-009 | Pet name uniqueness to be enforced in Python backend as confirmed by user |
| `RSK-005` | Mitigate | Low | DEC-019 | Cache behavior validated by user. cachetools.TTLCache accepted as equivalent |
| `RSK-006` | Resolved | Low | EV-AV-001 | Hybrid integration approach decided: side-by-side (separate URLs) |
| `RSK-007` | Mitigate | Low | EV-AV-002 | Rollback strategy decided: dual-run (both backends available) |
| `RSK-008` | Accept | Low | — | 71.6% branch coverage accepted; uncovered branches to be analyzed during parity testing |
| `RSK-009` | Accept | Low | — | No authentication required; acceptable for demo application |
| `RSK-010` | Mitigate | Low | DEC-011 | Rename to petclinic-api; low risk |
| `RSK-011` | Mitigate | Low | DEC-019 | Python dependencies to be added in Phase 4 implementation |
| `RSK-012` | Accept | Low | EV-AV-009 | Visit update not supported; confirmed insert-only. REST API should not expose PUT/PATCH for visits |
| `RSK-013` | Mitigate | Low | — | Seed data to be ported as SQLAlchemy fixtures; avoid raw SQL |
| `RSK-014` | Accept | Low | — | Uncovered classes are startup classes; no functional impact |

## Candidate validation

| Candidate ID | Status | User feedback | Decision ID | Phase 4 eligibility |
|---|---|---|---|---|
| `MC-001` | ACCEPTED | Strangler Fig (API-first) confirmed as migration strategy | DEC-018 | YES |
| `MC-002` | REJECTED | Big Bang rejected in favor of Strangler Fig | DEC-018 | NO |
| `MC-003` | ACCEPTED | Database-first (SQLAlchemy models first) accepted implicitly as part of the bottom-up implementation approach | — | YES |
| `MC-004` | ACCEPTED | API-first (endpoints first) accepted as complementary approach in later stages | — | YES |
| `MC-005` | ACCEPTED | Dual-run parity test harness accepted. 30 functional scenarios confirmed as baseline | EV-AV-011 | YES |
| `MC-006` | ACCEPTED | Photo as Base64 in JSON confirmed | DEC-020 | YES |
| `MC-007` | REJECTED | Multipart file upload rejected in favor of Base64 approach | DEC-020 | NO |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| findings.md | analysis-validation | input | 42 findings validated against user feedback |
| risk-register.md | analysis-validation | input | 14 risks reviewed, user positions recorded |
| modernization-candidates.md | analysis-validation | input | 7 candidates accepted or rejected |
| user-answers (Phase 3) | analysis-validation | decision | All user decisions recorded as evidence |
| analysis-validation | business-rules-validation | depends | Business rules validation depends on analysis validation context |
| analysis-validation | pending-questions | depends | Pending questions depend on validated findings |
| analysis-validation | decision-summary | depends | Decision summary derived from validated findings |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `decision-facilitator` | Initial draft — all 42 findings, 14 risks, and 7 candidates validated with user |
