# Business Rules Validation

## Document control

| Field | Value |
|---|---|
| Artifact ID | `business-rules-validation` |
| Artifact path | `./modernization/validation/business-rules-validation.md` |
| Phase | `Phase 3 - Decisions` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `decision-facilitator` |
| Source inputs | `business-rules`, `functional-flows`, `functional-test-baseline`, `questions-log`, `decisions-log`, `user-answers` |
| Confidence | `High` |

## Purpose

Validate inferred and ambiguous business rules with the user, and confirm original functional scenarios as the parity test baseline.

## Scope

### In scope

- Validation of all 19 business rules (BR-001 to BR-019), particularly INFERRED and AMBIGUOUS ones
- Validation of all 14 functional flows (FF-001 to FF-014)
- Validation of all 30 functional test baseline scenarios (FTB-001 to FTB-030)
- Recording of corrected rules

### Out of scope

- Implementation details (Phase 4)
- Technical design

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-BRV-001` | user-answers (Phase 3) | user | Pet name uniqueness: Enforce in Python backend | High |
| `EV-BRV-002` | user-answers (Phase 3) | user | Telephone uniqueness: Allow duplicates (no constraint) | High |
| `EV-BRV-003` | user-answers (Phase 3) | user | Photo max size: Keep 1 MB limit | High |
| `EV-BRV-004` | user-answers (Phase 3) | user | XML endpoint: Not needed, JSON only for vets | High |
| `EV-BRV-005` | user-answers (Phase 3) | user | Monitoring parity: Not needed | High |
| `EV-BRV-006` | user-answers (Phase 3) | user | Functional test baseline: All 30 scenarios accepted | High |
| `EV-BRV-007` | business-rules.md | analysis | 19 business rules extracted from code | High |
| `EV-BRV-008` | functional-flows.md | analysis | 14 functional flows documented | High |
| `EV-BRV-009` | functional-test-baseline.md | analysis | 30 functional test scenarios | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-BRV-001` | All business rules are captured in code (no external business specification exists) | High | Confirmed — no external spec surfaced | VALIDATED |
| `ASM-BRV-002` | Seed data (10 owners, 13 pets, 6 vets, etc.) is reference data for parity testing | Low | Confirmed by user acceptance of 30 scenarios | VALIDATED |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-BRV-001` | Photo upload MAX_PHOTO_SIZE = 1,048,576 (1 MB) is hard-coded — user confirmed 1 MB limit is acceptable | Low | Agent | Keep as configurable constant in Python implementation | OPEN |
| `ISS-BRV-002` | Visit date defaults to LocalDate.now() — user did not request changes to this behavior | Low | Agent | Maintain default-to-today behavior in Python | OPEN |

## Business rule validation

| Rule ID | Rule name | Previous status | Validation result | Corrected rule text | Decision ID | Impact on flows/tests | Status |
|---|---|---|---|---|---|---|---|
| `BR-001` | Owner creation | CONFIRMED | VALIDATED | No change needed | — | FF-001, FTB-001 to FTB-003 | VALIDATED |
| `BR-002` | Owner update | CONFIRMED | VALIDATED | No change needed | — | FF-002, FTB-004 | VALIDATED |
| `BR-003` | Owner search by last name | CONFIRMED | VALIDATED | Prefix match confirmed; empty returns all; single result auto-redirect; zero results returns error | — | FF-003, FTB-005 to FTB-008 | VALIDATED |
| `BR-004` | Owner details display | CONFIRMED | VALIDATED | Pets sorted alphabetically, case-insensitive confirmed | — | FF-004, FTB-009 | VALIDATED |
| `BR-005` | Pet creation under owner | CONFIRMED | VALIDATED | Name, type, birthDate required; photo optional (JPEG/PNG, max 1 MB) | DEC-020 | FF-005, FTB-010 to FTB-013 | VALIDATED |
| `BR-006` | Pet update | CONFIRMED | VALIDATED | Photo can be removed or replaced | — | FF-006, FTB-014 | VALIDATED |
| `BR-007` | Pet photo serving | CONFIRMED | VALIDATED | Base64 in JSON; return 404 if no photo | DEC-020 | FF-007, FTB-015 to FTB-016 | VALIDATED |
| `BR-008` | Pet visit display | CONFIRMED | VALIDATED | Visits sorted by date descending confirmed | — | FF-008, FF-009, FTB-020, FTB-028 | VALIDATED |
| `BR-009` | Visit creation | CONFIRMED | VALIDATED | Date defaults to today; description required; insert-only confirmed | — | FF-008, FTB-017 to FTB-019 | VALIDATED |
| `BR-010` | Vet list with specialties | CONFIRMED | VALIDATED | Caching with cachetools.TTLCache confirmed; specialties alphabetical case-insensitive | DEC-019 | FF-010 to FF-012, FTB-021 to FTB-023, FTB-029 | VALIDATED |
| `BR-011` | Pet type listing | CONFIRMED | VALIDATED | Types sorted alphabetically by name confirmed | — | FF-013, FTB-024 | VALIDATED |
| `BR-012` | Owner-pet data integrity (cascade) | CONFIRMED | VALIDATED | Cascade ALL confirmed; SQLAlchemy cascade = "all, delete-orphan" equivalent | — | All flows involving persistence | VALIDATED |
| `BR-013` | Telephone format | CONFIRMED | VALIDATED | Digits only, max 10 digits, no fraction — no change | — | FF-001, FTB-003 | VALIDATED |
| `BR-014` | Pet name uniqueness (per owner, case-insensitive) | INFERRED | CORRECTED | **Corrected rule:** Pet name must be unique per owner (case-insensitive). Enforce via SQLAlchemy unique constraint on (owner_id, name) and application-layer validation. | EV-BRV-001 | FF-005, FF-006, FTB-010 | CORRECTED |
| `BR-015` | Seed reference data | CONFIRMED | VALIDATED | 6 pet types, 3 specialties, 10 owners, 13 pets, 6 vets, 4 visits — confirmed as reference data | — | All flows, FTB-005, FTB-009, FTB-021 | VALIDATED |
| `BR-016` | Vet specialties relationship (many-to-many) | CONFIRMED | VALIDATED | Many-to-many with join table confirmed | — | FF-010, FTB-021, FTB-022, FTB-029 | VALIDATED |
| `BR-017` | Owner telephone uniqueness | INFERRED | VALIDATED | **No correction needed.** Duplicate telephones allowed, no uniqueness constraint required. | EV-BRV-002 | FF-001 | VALIDATED |
| `BR-018` | Crash/error demonstration page | CONFIRMED | VALIDATED | /oups endpoint — include in API parity (return JSON error instead of page) | — | FF-014, FTB-025 | VALIDATED |
| `BR-019` | Photo content type restriction | CONFIRMED | VALIDATED | JPEG/PNG only, max 1 MB confirmed. No change to limits. | EV-BRV-003 | FF-005, FF-006, FTB-012, FTB-013, FTB-026 | VALIDATED |

### Ambiguous rules resolution

| Rule ID | Ambiguity | Resolution | Evidence |
|---|---|---|---|
| BR-014 | Pet name uniqueness: Owner.getPet() does case-insensitive lookup but no DB unique constraint | User confirmed: ENFORCE uniqueness in Python backend. Add unique constraint on (owner_id, name). | EV-BRV-001 |
| BR-017 | Telephone uniqueness: no explicit business requirement | User confirmed: Allow duplicates. No constraint needed. | EV-BRV-002 |
| BR-010 | Cache behavior: Caffeine defaults not explicitly configured | User confirmed: cachetools.TTLCache with standard defaults is acceptable equivalent. | DEC-019 |

## Functional scenario validation

| Scenario ID | Name | Validation result | Correction | Decision ID | Phase 4 parity test eligibility |
|---|---|---|---|---|---|
| `FTB-001` | Create owner with valid data | VALIDATED | No correction | — | YES |
| `FTB-002` | Create owner with missing required fields | VALIDATED | No correction | — | YES |
| `FTB-003` | Create owner with invalid telephone | VALIDATED | No correction | — | YES |
| `FTB-004` | Update existing owner | VALIDATED | No correction | — | YES |
| `FTB-005` | Search owners by last name — multiple results | VALIDATED | No correction | — | YES |
| `FTB-006` | Search owners by last name — single result redirect | VALIDATED | No correction | — | YES |
| `FTB-007` | Search owners by last name — no results | VALIDATED | No correction | — | YES |
| `FTB-008` | Search owners with empty last name | VALIDATED | No correction | — | YES |
| `FTB-009` | View owner details with pets | VALIDATED | No correction | — | YES |
| `FTB-010` | Create pet with valid data (no photo) | VALIDATED | No correction | — | YES |
| `FTB-011` | Create pet with missing name | VALIDATED | No correction | — | YES |
| `FTB-012` | Create pet with invalid photo type | VALIDATED | No correction | — | YES |
| `FTB-013` | Create pet with valid photo (JPEG) | VALIDATED | No correction | — | YES |
| `FTB-014` | Update pet name | VALIDATED | No correction | — | YES |
| `FTB-015` | Serve pet photo | VALIDATED | No correction | — | YES |
| `FTB-016` | Serve pet photo when none exists | VALIDATED | No correction | — | YES |
| `FTB-017` | Create visit with default date | VALIDATED | No correction | — | YES |
| `FTB-018` | Create visit with explicit date | VALIDATED | No correction | — | YES |
| `FTB-019` | Create visit with empty description | VALIDATED | No correction | — | YES |
| `FTB-020` | View visits for pet | VALIDATED | No correction | — | YES |
| `FTB-021` | List vets (HTML) | VALIDATED | No correction | — | YES |
| `FTB-022` | List vets (JSON) | VALIDATED | No correction | — | YES |
| `FTB-023` | List vets (XML) | CORRECTED | **Dropped:** XML view not needed — JSON only for REST API | EV-BRV-004 | NO |
| `FTB-024` | List pet types | VALIDATED | No correction | — | YES |
| `FTB-025` | Error page /oups | VALIDATED | Return JSON error instead of HTML page | — | YES |
| `FTB-026` | Create pet with photo removal | VALIDATED | No correction | — | YES |
| `FTB-027` | Verify owner-pet cascade on save | VALIDATED | No correction | — | YES |
| `FTB-028` | Verify pet visit order (descending date) | VALIDATED | No correction | — | YES |
| `FTB-029` | Verify vet specialty order (alphabetical) | VALIDATED | No correction | — | YES |
| `FTB-030` | Verify owner pet order (alphabetical, case-insensitive) | VALIDATED | No correction | — | YES |

## Rules still requiring validation

| Rule ID | Reason | Blocking Phase 4 | Required question |
|---|---|---|---|
| — | All 19 business rules have been validated, corrected, or rejected with user confirmation. No unresolved rules remain. | NO | — |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| business-rules.md | business-rules-validation | input | All 19 rules validated against user feedback |
| functional-flows.md | business-rules-validation | input | All 14 flows reference validated rules |
| functional-test-baseline.md | business-rules-validation | input | 30 scenarios validated; FTB-023 rejected (XML out of scope) |
| user-answers (Phase 3) | business-rules-validation | decision | BR-014 corrected; BR-017 confirmed; BR-019 confirmed |
| business-rules-validation | business-rules-catalog | unlocks | Validated rules feed into the catalog |
| business-rules-validation | pending-questions | unlocks | Pending questions informed by validated rules |
| business-rules-validation | decision-summary | unlocks | Decision summary includes rule validation outcomes |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `decision-facilitator` | Initial draft — all 19 business rules and 30 scenarios validated with user |
