# Open Issues Log

## Document control

| Field | Value |
|---|---|
| Artifact ID | `open-issues-log` |
| Artifact path | `./logs/open-issues.md` |
| Phase | `Cross-phase` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `user-answers`, `code-analysis` |
| Confidence | `Medium` |

## Purpose

Track unresolved issues, blockers and deferred questions during the Spring Petclinic to Python/FastAPI migration.

## Scope

### In scope

- Issues deferred to Phase 2 (CODE_ANALYSIS_REQUIRED)
- Issues that remain undecided (USER_DECISION_REQUIRED)
- Gaps and unknowns identified during Phase 1

### Out of scope

- Implementation tasks
- Validated decisions

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-ISS-001` | Q-005 answer | user | Hybrid architecture integration undecided | High |
| `EV-ISS-002` | Q-018 answer | user | Rollback expectations undecided | High |
| `EV-ISS-003` | code analysis | code | Three persistence backends need consolidation analysis | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| ASM-004 | Three repository impls can be consolidated into one SQLAlchemy ORM | Architecturally significant | Analyze SQL queries in Phase 2 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| ISS-001 | Hybrid architecture integration approach not decided | Medium | User | Evaluate in Phase 2 | OPEN |
| ISS-002 | Rollback strategy not decided | Medium | User | Determine rollback approach | OPEN |
| ISS-003 | H2 database to SQLite equivalence needs validation | Low | Agent | Validate SQLite compatibility in Phase 2 | OPEN |

## Open issues

| Issue ID | Phase | Type | Description | Severity | Blocking | Owner | Required action | Due/needed by | Status | Related artifacts |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `ISS-001` | Phase 1 | context | Hybrid architecture integration: how will the existing JSP frontend communicate with the new Python backend? Options: side-by-side, API gateway, or JSP calling Python API directly | Medium | NO | User | Evaluate architectural options and make decision | Phase 3 | RESOLVED | questionnaire, modernization-setup, analysis-validation |
| `ISS-002` | Phase 1 | decision | Rollback strategy not defined: should the system support rollback to Java backend, fix-forward only, or dual-run initially? | Medium | NO | User | Determine rollback expectations | Phase 3 | RESOLVED | modernization-setup, analysis-validation |
| `ISS-003` | Phase 2 | code | Database adaptation: H2 uses different SQL dialect and features vs. SQLite. Need to verify SQLAlchemy ORM can handle the petclinic data model equivalently (especially auto-generated IDs, sequences, cascade operations) | Low | NO | Agent | Phase 2 analysis complete: SQLAlchemy models defined in analysis/business-rules.md and analysis/impacted-components.md. Validation of SQLite compatibility still needed in Phase 3. | Phase 3 | OPEN | tech-inventory, modernization-setup, business-rules, impacted-components |
| `ISS-004` | Phase 2 | code | Three existing repository implementations (JPA, JDBC, Spring Data JPA) need to be analyzed to ensure one SQLAlchemy ORM implementation covers all three | Medium | NO | Agent | Phase 2 analysis complete: FND-003 documents all 3 implementations' differences. Consolidation feasibility assessed in modernization-candidates.md (MC-003). Detailed comparison available in findings.md. | Phase 3 | OPEN | modernization-setup, findings, modernization-candidates |
| `ISS-005` | Phase 2 | code | Caffeine caching implementation for vets: need to determine equivalent caching approach in Python (Redis? aiocache? in-memory dict?) | Low | NO | Agent | Phase 2 analysis: cachetools.TTLCache recommended as lightweight equivalent (see modernization-candidates.md). Decision still needed on specific library. | Phase 3 | OPEN | modernization-setup, modernization-candidates |
| `ISS-006` | Phase 2 | testing | Existing test suite validation: need to run `./mvnw verify` to confirm existing tests pass and establish baseline coverage metrics | Low | NO | Agent | Phase 2 RESOLVED: `./mvnw verify` executed. 84 tests pass, 0 failures. Coverage: 82.2% line, 71.6% branch, 86.6% method, 94.4% class. See coverage-baseline.md. | Phase 2 | RESOLVED | tech-inventory, coverage-baseline |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| ISS-001 | modernization-setup | blocking | Hybrid architecture decision needed for target state definition |
| ISS-002 | modernization-setup | blocking | Rollback expectations needed for completion |
| ISS-003 | tech-inventory | informing | DB compatibility analysis needed |
| ISS-004 | tech-inventory | informing | Repository consolidation analysis needed |
| ISS-005 | modernization-setup | informing | Caching technology decision needed |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — all Phase 1 open issues captured |
| `0.2` | `2026-06-11` | `code-analyzer` | Phase 2 update — ISS-006 resolved (tests verified); ISS-003/004/005 updated with Phase 2 analysis results |
| `0.3` | `2026-06-11` | `decision-facilitator` | Phase 3 update — ISS-001 (hybrid integration) and ISS-002 (rollback) resolved with user decisions |
