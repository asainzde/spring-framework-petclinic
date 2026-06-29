# Modernization Readiness Score

## Document control

| Field | Value |
|---|---|
| Artifact ID | `readiness-score` |
| Artifact path | `./analysis/readiness-score.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `feasibility-report`, `risk-register`, `business-rules`, `functional-flows`, `functional-test-baseline`, `modernization-candidates` |
| Confidence | `High` |

## Purpose

Score readiness to proceed with modernization planning for the Spring Framework Petclinic to Python/FastAPI migration. Scores are evidence-based, with gaps and their impact transparently explained.

## Scope

### In scope

- 14 readiness dimensions scored 1-5
- Evidence, gaps, and recommendations for each dimension
- Critical blockers and recommended next actions

### Out of scope

- Implementation planning
- Risk acceptance

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-RS-001` | feasibility-report | analysis | Technical: High; Testing: High; Rollback: Low | High |
| `EV-RS-002` | risk-register | analysis | 14 risks; 2 critical (RSK-006, RSK-007) | High |
| `EV-RS-003` | business-rules | analysis | 19 rules extracted (16 CONFIRMED, 1 INFERRED, 2 AMBIGUOUS/CONFIRMED-mixed) | High |
| `EV-RS-004` | functional-flows | analysis | 14 flows documented with full details | High |
| `EV-RS-005` | functional-test-baseline | analysis | 30 scenarios; 22 AUTOMATION_READY | High |
| `EV-RS-006` | modernization-candidates | analysis | 7 candidates proposed | High |
| `EV-RS-007` | tech-inventory | analysis | Source + target tech stacks fully inventoried | High |
| `EV-RS-008` | coverage-baseline | analysis | 84 tests; 82.2% line, 71.6% branch coverage | High |
| `EV-RS-009` | DEC-001 to DEC-017 | user | 17 decisions made; 2 unresolved (hybrid integration, rollback) | High |
| `EV-RS-010` | pyproject.toml | code | Python scaffold exists but incomplete | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-RS-001` | Readiness scores reflect Phase 2 analysis only; scores may change after decisions are made | Medium | None — explicit assumption | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-RS-001` | Hybrid integration approach undecided — lowers architecture and deployment readiness | High | User | Evaluate and decide | OPEN |
| `ISS-RS-002` | Rollback strategy undecided — lowers rollback readiness score | High | User | Determine approach | OPEN |

## Overall readiness

Score: **3.6 / 5** — Moderate readiness
Confidence: **High**

The migration is technically feasible with a well-understood source codebase. Key gaps are in areas requiring user decisions (hybrid integration, rollback) and in some technical areas (photo storage, caching library selection, Python scaffold completeness).

## Dimension scores

| Dimension | Score | Evidence | Main gap | Recommendation |
|---|---|---|---:|---|
| Target context | **4** | EV-RS-007, EV-RS-009 | Target Python scaffold exists but is incomplete (pyproject.toml named gitlab-pipeline-api, missing SQLAlchemy/caching deps) | Extend pyproject.toml; rename to petclinic-api; add required dependencies |
| Code | **5** | EV-RS-007, EV-RS-008 | No meaningful gap. Source code is well-structured, well-documented, and all 84 tests pass. | Proceed with migration using code as truth |
| Architecture | **4** | EV-RS-001, EV-RS-002 (RSK-006) | Hybrid integration approach undecided — how JSP and Python API coexist is not defined | Decide hybrid integration approach; strangler fig pattern is recommended (MC-001) |
| Dependencies | **4** | EV-RS-010, EV-RS-002 (RSK-011) | Python dependencies (SQLAlchemy, aiosqlite, caching) not yet declared; Java deps well-understood | Add Python dependencies; evaluate caching libraries |
| Testing | **4** | EV-RS-005, EV-RS-008 | Strong baseline (84 tests, 82.2% coverage); 22 of 30 parity scenarios automatable; 3 scenarios need test data | Prepare test data (photo files); define dual-run test framework (MC-005) |
| Functional parity | **5** | EV-RS-003, EV-RS-004 | All 19 business rules identified; all 14 functional flows documented; scope is full parity | Proceed with parity validation |
| CI/CD | **3** | EV-RS-007, EV-RS-001 | Java CI exists (GitHub Actions + SonarCloud); Python CI not defined; Docker config for Python pending | Set up Python CI pipeline; define Docker build for FastAPI |
| Observability | **2** | EV-RS-001 (AOP: CallMonitoringAspect exists in Java) | Java has JMX monitoring via CallMonitoringAspect; Python observability not defined | Decide if monitoring parity is needed (low priority for demo app) |
| Security | **5** | EV-RS-002 (FND-010) | Application has no security requirements. No change needed. | No action required |
| Data | **3** | EV-RS-002 (RSK-001, RSK-002, RSK-013) | Repository consolidation (3 → 1) and H2→SQLite dialect differences are the highest-risk migration areas | Validate SQLAlchemy models against SQLite; dual-run compare all 3 Java profiles vs Python |
| Rollback | **1** | EV-RS-002 (RSK-007) | Rollback strategy is completely undecided | Decide rollback approach (dual-run recommended for strangler fig) |
| Functional knowledge | **4** | EV-RS-003, EV-RS-009 | Code is well-understood; 19 business rules captured; same team maintains both | Re-confirm rules with stakeholder in Phase 3 |
| Organizational complexity | **5** | EV-RS-009 (DEC-011: same team owns both) | No team handoff; single team responsible for both backends | No action required |
| Execution risk | **3** | EV-RS-002 (RSK-006, RSK-007), EV-RS-001 | Two critical risks undecided (hybrid integration, rollback); remaining risks manageable | Resolve critical risks before Phase 4 implementation |

## Critical blockers

| Blocker ID | Description | Dimension | Required action | Owner |
|---|---|---|---|---|
| `RBLK-001` | Hybrid architecture integration approach not decided — how JSP frontend and Python API will coexist is undefined | Architecture, deployment | Evaluate options: side-by-side, API gateway, or JSP-to-API. Strangler fig (MC-001) is recommended approach. | User |
| `RBLK-002` | Rollback strategy not decided — no mechanism to revert to Java backend or handle Python failures | Rollback, execution | Determine approach: dual-run, feature flags, or fix-forward only | User |

## Recommended next actions

| Action ID | Action | Why | Owner | Blocking |
|---|---|---|---|---|
| `RNA-001` | Decide hybrid integration approach (Q-005 resolution) | Unblocks deployment architecture decisions and project structure | User | YES (blocks implementation) |
| `RNA-002` | Decide rollback strategy (Q-018 resolution) | Unblocks execution risk assessment and deployment plans | User | YES (blocks production deployment) |
| `RNA-003` | Decide photo storage strategy (Base64 vs Multipart) | Unblocks REST API contract definition for pet endpoints | User/Agent | NO (can proceed with temp approach) |
| `RNA-004` | Add Python dependencies (SQLAlchemy, aiosqlite, cachetools, etc.) to pyproject.toml | Required before Python implementation can start | Agent | YES (blocks implementation) |
| `RNA-005` | Rename project from gitlab-pipeline-api to petclinic-api in pyproject.toml | Aligns with user decision (DEC-011) | Agent | NO (low impact) |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| feasibility-report | readiness-score | input | Technical/testing/rollback feasibility scores |
| risk-register | readiness-score | input | Risks lower specific dimension scores |
| business-rules | readiness-score | input | Functional knowledge score based on rules clarity |
| functional-flows | readiness-score | input | Functional parity score based on flow completeness |
| functional-test-baseline | readiness-score | input | Testing score informed by baseline completeness |
| modernization-candidates | readiness-score | input | Candidate availability informs readiness |
| readiness-score | analysis-validation | input | Scores to be validated in Phase 3 |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — all 14 dimensions scored and documented |
