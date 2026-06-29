# Modernization Candidates

## Document control

| Field | Value |
|---|---|
| Artifact ID | `modernization-candidates` |
| Artifact path | `./analysis/modernization-candidates.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `feasibility-report`, `findings`, `impacted-components`, `risk-register` |
| Confidence | `High` |

## Purpose

Describe candidate modernization approaches for migrating the Spring Framework Petclinic backend to Python/FastAPI. This artifact documents alternatives, trade-offs, dependencies, and decisions required — it does NOT constitute a final plan, backlog, or implementation sequence.

## Scope

### In scope

- Candidate migration strategies (architecture, data, testing, deployment)
- Trade-offs and evidence for each candidate
- Decisions required from the user
- Validation needs for Phase 3

### Out of scope

- Final epics, tasks, or implementation order
- Committed estimates or timelines
- Implementation backlog

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-MC-001` | feasibility-report | analysis | Technical feasibility: High; Rollback feasibility: Low | High |
| `EV-MC-002` | findings (FND-001 to FND-042) | analysis | Full technical and functional findings | High |
| `EV-MC-003` | impacted-components | analysis | 24 components, 10 couplings | High |
| `EV-MC-004` | risk-register | analysis | 14 risks identified | High |
| `EV-MC-005` | DEC-001 to DEC-017 | user | User decisions: Python-native patterns, hybrid, full parity | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-MC-001` | User decisions from Phase 1 remain valid for candidate evaluation | High | Re-confirm in Phase 3 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-MC-001` | Hybrid integration approach undecided — affects architecture candidate | High | User | Evaluate and decide | OPEN |
| `ISS-MC-002` | Rollback strategy undecided — affects migration execution approach | High | User | Determine approach | OPEN |

## Candidate summary

| Candidate ID | Name | Description | Source findings | Expected benefit | Constraints | Risks | Decisions needed | Status |
|---|---|---|---|---|---|---|---|---|
| `MC-001` | Strangler Fig (API-first) | Build Python FastAPI REST API alongside Java backend; maintain JSP on Java; migrate endpoints one by one; frontend switches to Python API gradually | FND-001, FND-005, FND-031 | Incremental delivery, reduced risk, continuous validation | JSP must continue unchanged; dual deployment | RSK-006 (hybrid integration), RSK-007 (rollback) | Hybrid integration approach, rollback strategy | PROPOSED |
| `MC-002` | Big Bang (full cutover) | Build complete Python backend in isolation; cut over all at once from Java to Python | FND-002 (thin service layer), FND-011 (solid tests) | Simpler deployment, no hybrid complexity | Full feature completion before cutover; higher upfront effort | RSK-001 (repo mismatch), RSK-002 (SQLite), RSK-003 (photo) | None (but higher risk) | PROPOSED |
| `MC-003` | Database-first (SQLAlchemy models first) | Implement SQLAlchemy models and seed data first, then service layer, then API endpoints — bottom-up | FND-003, FND-007, FND-025, FND-026 | Early validation of data model on SQLite; risk reduction for ORM mapping | May need API adjustments later | RSK-001, RSK-002, RSK-013 | Photo storage strategy | PROPOSED |
| `MC-004` | API-first (endpoints first) | Implement FastAPI route structure and Pydantic models first, then wire to (initially mocked) service layer | FND-001, FND-014 to FND-020 (business rules) | Early API contract definition; enables parallel frontend development | Mock layer must be replaced with real implementation | RSK-003 (photo API design), RSK-005 (cache API design) | Photo storage strategy | PROPOSED |
| `MC-005` | Dual-run parity test harness | Implement test framework that runs identical scenarios against Java and Python backends, comparing results | FND-011, FND-012, FND-040 | Continuous validation throughout migration; catches regressions early | Test infrastructure effort before feature migration; needs shared test data | RSK-008 (test coverage gaps) | None (recommended) | PROPOSED |
| `MC-006` | Photo as Base64 in JSON | Store pet photos as Base64-encoded strings in JSON payload | FND-022, FND-024 | Simple API contract, no multipart complexity | Larger payload size (33% overhead), memory usage | RSK-003 (photo complexity) | Photo storage strategy | PROPOSED |
| `MC-007` | Photo as multipart file upload | Use FastAPI UploadFile for separate photo upload endpoint | FND-022, FND-024 | REST-idiomatic, efficient binary transfer | More complex API contract (two-step upload for pet+photo) | RSK-003 (photo complexity) | Photo storage strategy | PROPOSED |

## Candidate details

### `MC-001` - Strangler Fig (API-first)

#### Problem addressed

Need to migrate from Java Spring to Python/FastAPI without disrupting existing JSP users.

#### Option description

Build the Python FastAPI REST API as a parallel service. The existing Java backend continues serving JSP views unchanged. During the strangler phase, individual pages progressively switch from Java-rendered JSP to JavaScript calling the Python API. Eventually the Java backend is retired.

This is the approach selected by the user in Phase 1 (DEC-002: hybrid/monolith-first architecture).

#### Trade-offs

| Advantage | Disadvantage | Evidence |
|---|---|---|
| Minimal disruption to existing users | Two backends must run simultaneously during transition | EV-MC-005 (DEC-003) |
| Each endpoint can be validated before cutover | Hybrid integration approach (how JSP calls API) not yet decided | EV-MC-004 (RSK-006) |
| Rollback is simpler (keep Java running concurrently) | Requires port/URL management for two services | EV-MC-001 (feasibility-report) |
| Incremental delivery reduces risk | Higher infrastructure cost during transition | — |

#### Validation needed in Phase 3

| Question | Why it matters | Options |
|---|---|---|
| How does JSP frontend communicate with Python API? | Determines deployment topology and frontend changes needed | (1) Side-by-side: separate ports/URLs; (2) API gateway: routes /api/* to Python; (3) JSP-to-API: JSP calls Python via AJAX |
| When can Java backend be retired? | Defines end state of strangler fig pattern | After all endpoints validated; after all users migrated |

---

### `MC-003` - Database-first (SQLAlchemy models first)

#### Problem addressed

Three repository implementations (JDBC, JPA, Spring Data JPA) must be consolidated into a single SQLAlchemy ORM. This is the highest-risk area per the risk register (RSK-001, RSK-002).

#### Option description

Start by implementing the SQLAlchemy model layer (SQLAlchemy declarative models for Owner, Pet, PetType, Vet, Specialty, Visit) and seed data. Validate against SQLite that all CRUD operations work correctly. Then build the service layer on top, then FastAPI endpoints.

#### Trade-offs

| Advantage | Disadvantage | Evidence |
|---|---|---|
| Early validation of the riskiest migration path | Delays API endpoint delivery | EV-MC-002 (FND-003), EV-MC-004 (RSK-001, RSK-002) |
| Seed data can be verified immediately | May need to refactor models when service layer is added | EV-MC-002 (FND-039) |
| Cascade behavior and relationships tested early | — | EV-MC-002 (FND-026) |
| Enables parallel work on service layer later | — | — |

#### Validation needed in Phase 3

| Question | Why it matters | Options |
|---|---|---|
| Can SQLAlchemy cascade = "all, delete-orphan" reproduce JPA CascadeType.ALL behavior exactly? | Data integrity rule BR-012 depends on correct cascade | Test with all CRUD operations |
| Does SQLite autoincrement behavior match H2 IDENTITY generation? | ID generation rule varies by database | Test ID values after seed data + inserts |

---

### `MC-005` - Dual-run parity test harness

#### Problem addressed

Need to validate that the Python backend produces functionally equivalent results to the Java backend (DEC-012: full parity testing).

#### Option description

Build a test framework (pytest-based) that defines shared test scenarios (from functional-test-baseline). Each scenario runs against both the Java backend (via HTTP, if running) and the Python FastAPI backend (via TestClient or HTTP). Results are compared automatically.

#### Trade-offs

| Advantage | Disadvantage | Evidence |
|---|---|---|
| Continuous validation throughout migration | Test infrastructure effort before feature work | EV-MC-001 (feasibility-report: Testing feasibility High) |
| Catches regressions early | Requires both backends running during test execution | EV-MC-002 (FND-011: 84 tests passing) |
| Provides confidence for cutover | Test scenario maintenance cost | EV-MC-003 (functional-test-baseline: 30 scenarios) |
| Can be used even during strangler fig transition | — | — |

#### Validation needed in Phase 3

| Question | Why it matters | Options |
|---|---|---|
| Should parity tests compare HTTP responses or just internal service results? | HTTP response comparison validates full stack; service-only validates logic | HTTP-level (recommended for REST API) |
| Should the Java backend be started as part of the test suite? | Determines test orchestration complexity | Yes, for automated dual-run; No, for manual comparison |

---

### `MC-006` / `MC-007` - Photo storage strategy

#### Problem addressed

Pet photos are stored as BLOBs in the database and served as binary HTTP responses. The REST API needs a strategy for receiving and serving photos.

#### Option descriptions

- **MC-006 (Base64)**: Photos are Base64-encoded and included in the JSON payload as a string field. The pet creation/update endpoint accepts a JSON body with Base64 photo data.
- **MC-007 (Multipart)**: Photos are uploaded via multipart/form-data. The pet creation endpoint accepts both form fields and a file upload via FastAPI's UploadFile.

#### Trade-offs

| Advantage | Disadvantage | Evidence |
|---|---|---|
| MC-006: Simple single-request API, no multipart complexity | MC-006: 33% payload overhead, memory for large files | EV-MC-002 (FND-024) |
| MC-007: REST-idiomatic, no Base64 encoding/decoding overhead | MC-007: Two-step or multipart request needed for pet+photo | EV-MC-002 (FND-022) |
| MC-006: Easy to test with JSON payloads | MC-006: Binary data in JSON is less common | — |
| MC-007: Handles large files efficiently (streaming) | MC-007: More complex validation (file type, size) | — |

#### Validation needed in Phase 3

| Question | Why it matters | Options |
|---|---|---|
| Is the photo feature critical (must be migrated 1:1) or can it be simplified? | Determines effort and API design | (1) Full parity: Base64 or multipart; (2) Simplified: store photo URL, defer to static file |
| What is the maximum expected photo size in practice? | Determines if 1 MB limit is sufficient | Confirm with user/stakeholder |

## Not a backlog

This artifact describes candidate approaches, alternatives, trade-offs, dependencies, and decisions required. It does NOT define:
- Implementation epics or tasks
- Implementation order or sequence
- Committed estimates or timelines
- Final backlog or roadmap

These belong to Phase 4 (documentation and planning).

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| feasibility-report | MC-001 to MC-007 | input | Feasibility dimensions inform candidate options |
| findings (FND-001 to FND-042) | MC-001 to MC-007 | input | Specific findings drive candidate choices |
| impacted-components (CMP-001 to CMP-024) | MC-001 to MC-007 | input | Component complexity informs trade-offs |
| risk-register (RSK-001 to RSK-014) | MC-001 to MC-007 | input | Risks influence candidate evaluation |
| modernization-candidates | readiness-score | input | Candidate availability affects readiness |
| modernization-candidates | modernization-plan | input | Candidates feed into detailed migration plan |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — 7 modernization candidates proposed |
