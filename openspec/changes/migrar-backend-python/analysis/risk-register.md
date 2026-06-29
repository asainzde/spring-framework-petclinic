# Risk Register

## Document control

| Field | Value |
|---|---|
| Artifact ID | `risk-register` |
| Artifact path | `./analysis/risk-register.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `findings`, `impacted-components`, `business-rules`, `functional-test-baseline` |
| Confidence | `High` |

## Purpose

Record modernization risks and mitigation options for the Spring Framework Petclinic to Python/FastAPI migration. Risks are identified but not accepted on behalf of the user.

## Scope

### In scope

- Technical, functional, data, deployment, testing, rollback, and execution risks
- Probabilities, impacts, severities, evidence
- Mitigation suggestions and early warning signals

### Out of scope

- Risk acceptance or closure
- Implementation of mitigations

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-RSK-001` | findings (FND-003, FND-022, FND-024, FND-026, FND-030, FND-038) | analysis | Key technical findings with risk implications | High |
| `EV-RSK-002` | impacted-components | analysis | Component impact analysis | High |
| `EV-RSK-003` | business-rules (BR-001 to BR-019) | analysis | Business rules that must be preserved | High |
| `EV-RSK-004` | functional-test-baseline | analysis | 30 test scenarios; 22 automatable, 3 need test data, 1 needs harness | High |
| `EV-RSK-005` | `./mvnw verify` (execution) | execution | 84 tests pass; solid baseline | High |
| `EV-RSK-006` | ISS-001, ISS-002 (open-issues) | analysis | Hybrid integration and rollback undecided | High |
| `EV-RSK-007` | pyproject.toml | code | Current Python scaffold missing SQLAlchemy, caching dependencies | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-RSK-001` | Risk register captures all significant risks for Phase 2 | High | Review with team/stakeholder in Phase 3 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-RSK-001` | Hybrid integration architecture undecided — multiple risks depend on this decision | High | User | Evaluate and decide | OPEN |
| `ISS-RSK-002` | Rollback strategy undecided — rollback risks cannot be fully evaluated | High | User | Determine approach | OPEN |

## Risk register

| Risk ID | Description | Category | Probability | Impact | Severity | Evidence | Affected area | Business rules/flows affected | Decision required | Mitigation suggestion | Early warning signals | Recommended tests | Status |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `RSK-001` | Repository consolidation mismatch: the single SQLAlchemy ORM implementation may produce different query results than one or more of the three Java repository implementations | Technical | Medium | High | High | EV-RSK-001 (FND-003, FND-030) | Data layer (CMP-004, CMP-005, CMP-006) | BR-003 (owner search), BR-005 (pet creation), BR-009 (visit), BR-012 (cascade) | None | Implement dual-run comparison testing: run same test against Java (all 3 profiles) and Python; compare results | Tests pass on Java but fail on Python; SQL differences in JOIN patterns | FTB-005 (owner search), FTB-009 (owner details), FTB-010 (pet create), FTB-017 (visit create) — run against all 3 profiles | OPEN |
| `RSK-002` | SQLite dialect incompatibility: H2-specific SQL features (e.g., IDENTITY generation, date functions, BLOB handling) may not have exact equivalents in SQLite | Data | Medium | High | High | EV-RSK-001 (FND-025, FND-028) | DB schema (CMP-014) | BR-012 (cascade), BR-015 (seed data) | None | Use SQLAlchemy abstraction layer; test all CRUD operations against SQLite in-memory; prepare manual SQL adjustments if needed | Schema creation errors; ID generation failures; date parsing exceptions | FTB-001, FTB-005, FTB-010, FTB-017, FTB-021 — verify with SQLite backend | OPEN |
| `RSK-003` | Photo storage/retrieval complexity: binary photo data (BLOB), size validation (1 MB), content type validation (JPEG/PNG) add significant REST API complexity | Technical | High | Medium | High | EV-RSK-001 (FND-022, FND-024) | PetController (CMP-021), Pet entity (CMP-001) | BR-005, BR-006, BR-007, BR-019 | Photo storage strategy (Base64 vs multipart vs filesystem) | Adopt multipart file upload for REST API; validate content type and size on server side; store as Base64 in JSON or as file reference | Photo upload test failures; content type errors | FTB-012 (invalid type), FTB-013 (valid JPEG), FTB-015 (serve photo), FTB-026 (remove photo) | OPEN |
| `RSK-004` | Pet name uniqueness not enforced at DB level — may cause data inconsistency | Functional | Medium | Low | Medium | EV-RSK-003 (BR-014) | Owner/Pet entities (CMP-001) | BR-014 | Decide whether to enforce or allow duplicate pet names per owner | Add unique constraint on (owner_id, name) in SQLite; validate at application level | Duplicate pet names in test data | FTB-010 (pet creation) — create second pet with same name | OPEN |
| `RSK-005` | Cache behavior mismatch: Python caching library may not match Caffeine's default eviction/expiry behavior | Technical | Medium | Medium | Medium | EV-RSK-001 (FND-008, FND-032) | Cache config (CMP-012), Vets flow (FF-010) | BR-010 | Python caching library choice | Use `cachetools.TTLCache` with explicit TTL; document expected behavior; test cache invalidation | Cache hit ratios differ between Java/Python during dual-run | FTB-021 (vet list) — run multiple times; verify same results with/without cache | OPEN |
| `RSK-006` | Hybrid deployment integration: JSP frontend and Python backend integration mechanism not defined | Architecture | High | High | Critical | EV-RSK-006 (ISS-001) | Deployment architecture | All flows (UI) | How JSP ↔ Python API integration works | Evaluate 3 options: (1) Side-by-side with separate URLs; (2) API gateway routing; (3) JSP calls Python API via AJAX | Deployment topology discussions stalled | End-to-end flow tests across both backends | OPEN |
| `RSK-007` | Rollback strategy undefined: no mechanism to revert or switch between Java and Python backends | Execution | High | High | Critical | EV-RSK-006 (ISS-002) | Deployment, operations | All | Rollback approach | (1) Dual-run: maintain both backends until Python is proven; (2) Feature flags for API routing; (3) Fix-forward only with compensation | Production incident with Python backend; no fallback | Dual-run parity tests as gating criteria for cutover | OPEN |
| `RSK-008` | Incomplete test coverage: 71.6% branch coverage may miss edge cases in conditional logic | Testing | Medium | Medium | Medium | EV-RSK-005 (JaCoCo 71.6% branch) | All controllers | BR-003 (owner search branching), BR-005 (pet validation branching) | None | Analyze uncovered branches in JaCoCo report; add parity tests for uncovered paths | Existing Java tests miss edge cases that fail in Python parity | FTB-007 (no search results), FTB-008 (empty search), FTB-011 (pet missing name) — cover the critical branches | OPEN |
| `RSK-009` | No authentication/authorization: application has no security — acceptable today but may need security when exposed as API | Security | Low | Medium | Low | EV-RSK-001 (FND-010) | All endpoints | All | None (deferred) | Consider adding API security (API keys, JWT) if publicly exposed; not needed for dev parity | — | — | OPEN |
| `RSK-010` | Rename from gitlab-pipeline-api to petclinic-api may break references in IDE, scripts, or external tools | Execution | Low | Low | Low | EV-RSK-007 (pyproject.toml has name = "gitlab-pipeline-api") | Build config (CMP-019) | None | None | Rename after initial scaffold; check for any GitLab CI references; no external dependencies confirmed | — | — | OPEN |
| `RSK-011` | Python dependencies missing in pyproject.toml: SQLAlchemy, database driver (aiosqlite), caching library not yet declared | Technical | High | Low | Medium | EV-RSK-007 (pyproject.toml) | Build config (CMP-019) | All | None | Add dependencies early in implementation: SQLAlchemy, aiosqlite (or pysqlite), cachetools (or aiocache), pytest-asyncio, httpx | Import errors during Python development | Verify `pytest` runs after dependencies added | OPEN |
| `RSK-012` | Visit update semantic: VisitRepository.save() is insert-only for the JDBC profile (throws UnsupportedOperationException for updates) | Functional | Low | Medium | Medium | EV-RSK-001 (FND-038) | VisitRepository (CMP-004), VisitController (CMP-003) | BR-009 | Confirm REST API design: should visits have PUT/PATCH? | REST API should NOT expose PUT/PATCH for visits; only POST for creation | Tests attempt to update existing visit | FTB-017, FTB-018 (visit creation only) — no update test | OPEN |
| `RSK-013` | Seed data porting: data.sql contains H2-specific syntax that may not port cleanly to SQLite | Data | Medium | Low | Low | EV-RSK-001 (FND-039) | DB seed data (CMP-015) | BR-015 | None | Port seed data as SQLAlchemy fixtures (Python list of model instances); avoid raw SQL | Seed data loading errors | FTB-021 (vet list), FTB-005 (owner search) — verify seed data counts | OPEN |
| `RSK-014` | JaCoCo uncovered classes (2 of 36): startup/initialization classes not covered — may hide subtle config issues | Testing | Low | Low | Low | EV-RSK-005 (94.4% class coverage) | PetclinicInitializer (CMP-007) | — | None | Review the 2 uncovered classes; they are likely PetclinicInitializer and PetclinicApplicationConfig — no migration impact | — | — | OPEN |

## Critical risks requiring user decision

| Risk ID | Question to resolve | Options | Recommended discussion |
|---|---|---|---|
| RSK-006 | How should the hybrid architecture integrate the existing JSP frontend with the new Python API? | (1) Side-by-side: keep them on different ports/URLs; (2) API gateway: route /api/petclinic/* to Python, rest to Java; (3) JSP-to-API: JSP calls Python API via AJAX for dynamic content | Impacts deployment, port management, URL structure; Option 2 (gateway) is the most flexible for strangler fig |
| RSK-007 | What is the rollback strategy if the Python backend fails in production? | (1) Dual-run: maintain Java backend running alongside, compare responses; (2) Fix-forward: only move forward with fixes; (3) Feature flags: route traffic per feature | Dual-run is safest but doubles infrastructure cost; feature flags provide per-endpoint control |
| RSK-003 | How should photo upload be handled in the REST API? | (1) Base64-encoded in JSON body; (2) Multipart file upload; (3) Separate file storage server | Multipart is REST-idiomatic; Base64 is simpler but increases payload size; separate storage is overkill for petclinic |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| findings (FND-003, FND-008, FND-010, FND-022, FND-024, FND-026, FND-030, FND-038) | RSK-001 to RSK-014 | input | Technical findings drive risk identification |
| impacted-components (CMP-001 to CMP-024) | RSK-001 to RSK-014 | input | Component impact informs risk scope |
| business-rules (BR-001 to BR-019) | RSK-001 to RSK-014 | input | Business rules at risk |
| functional-test-baseline (FTB-001 to FTB-030) | RSK-001 to RSK-014 | input | Test scenarios sensitive to risks |
| risk-register | modernization-candidates | input | Risks inform candidate evaluation |
| risk-register | readiness-score | input | Risks lower readiness score |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — 14 risks identified and documented |
