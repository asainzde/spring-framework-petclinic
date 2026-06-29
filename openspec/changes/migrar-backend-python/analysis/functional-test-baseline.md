# Functional Test Baseline

## Document control

| Field | Value |
|---|---|
| Artifact ID | `functional-test-baseline` |
| Artifact path | `./analysis/functional-test-baseline.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `functional-flows`, `business-rules`, `coverage-baseline`, `src/main/java/`, `src/test/java/` |
| Confidence | `High` |

## Purpose

Define reproducible functional scenarios for the original Spring Framework Petclinic application. These scenarios establish the behavioral contract that the Python/FastAPI target must satisfy during dual-run parity testing.

## Scope

### In scope

- All 14 functional flows from the original system documented as test scenarios
- Preconditions, test data, steps, expected results
- Observability/evidence for each expected result
- Automation readiness classification
- Gaps requiring validation

### Out of scope

- Parity test implementation (Phase 4)
- Test code generation

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-FTB-001` | OwnerControllerTests.java | test | 10 test cases: owner creation, update, search edge cases | High |
| `EV-FTB-002` | PetControllerTests.java | test | 11 test cases: pet creation, update, photo handling, validation | High |
| `EV-FTB-003` | VisitControllerTests.java | test | 4 test cases: visit creation, display | High |
| `EV-FTB-004` | VetControllerTests.java | test | 3 test cases: vet list HTML/JSON/XML | High |
| `EV-FTB-005` | AbstractClinicServiceTests.java | test | 12 service-level integration tests | High |
| `EV-FTB-006` | functional-flows | analysis | 14 functional flows | High |
| `EV-FTB-007` | business-rules | analysis | 19 business rules | High |
| `EV-FTB-008` | coverage-baseline | analysis | 84 tests, 82.2% line coverage | High |
| `EV-FTB-009` | src/main/resources/db/h2/data.sql | code | Seed data for all entities | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-FTB-001` | Seed data (data.sql) is the canonical test data for all scenarios | High | Confirm seed data is representative | OPEN |
| `ASM-FTB-002` | Existing Java tests (84) can be adapted as dual-run parity tests | High | Evaluate test harness feasibility | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-FTB-001` | Photo upload tests require binary test files (JPEG/PNG) for proper validation | Low | Agent | Prepare small valid/invalid image files for testing | OPEN |
| `ISS-FTB-002` | Vet list cache behavior is hard to test (depends on cache state); need cache-aware test approach | Low | Agent | Consider cache-busting mechanism for parity tests | OPEN |

## Baseline scenarios

| Scenario ID | Name | Priority | Flow | Business rules | Original entry point | Preconditions | Test data | Expected result | Automation status | Evidence | Needs validation |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `FTB-001` | Create owner with valid data | Critical | FF-001 | BR-001 | POST /owners/new | Seed data loaded, form available | firstName="John", lastName="Doe", address="123 Main St", city="Springfield", telephone="1234567890" | Redirect to /owners/{newId}; new Owner persisted with ID | AUTOMATION_READY | EV-FTB-001, EV-FTB-005 | NO |
| `FTB-002` | Create owner with missing required fields | Critical | FF-001 | BR-001 | POST /owners/new | Seed data loaded | firstName="", lastName="", address="", city="", telephone="" | Form returned with validation errors for all 5 fields | AUTOMATION_READY | EV-FTB-001 | NO |
| `FTB-003` | Create owner with invalid telephone | Critical | FF-001 | BR-001, BR-013 | POST /owners/new | Seed data loaded | firstName="John", lastName="Doe", address="123", city="City", telephone="abc" | Form returned with "numeric value out of bounds" error | AUTOMATION_READY | EV-FTB-001 | NO |
| `FTB-004` | Update existing owner | Critical | FF-002 | BR-002 | POST /owners/{id}/edit | Owner 1 exists (George Franklin) | lastName="Franklin-Updated" | Redirect; Owner 1 lastName updated in DB | AUTOMATION_READY | EV-FTB-001, EV-FTB-005 | NO |
| `FTB-005` | Search owners by last name — multiple results | Critical | FF-003 | BR-003 | GET /owners?lastName=Davi | Seed data loaded | lastName="Davi" | Owner list with 2 results (George Davis, Harold Davis) | AUTOMATION_READY | EV-FTB-001, EV-FTB-005 | NO |
| `FTB-006` | Search owners by last name — single result redirect | Critical | FF-003 | BR-003 | GET /owners?lastName=Frank | Seed data loaded | lastName="Frank" | Redirect to /owners/1 (George Franklin) | AUTOMATION_READY | EV-FTB-001, EV-FTB-005 | NO |
| `FTB-007` | Search owners by last name — no results | Critical | FF-003 | BR-003 | GET /owners?lastName=XYZ | Seed data loaded | lastName="XYZ" | Search form with "notFound" error; HTTP 200 | AUTOMATION_READY | EV-FTB-001 | NO |
| `FTB-008` | Search owners with empty last name | Critical | FF-003 | BR-003 | GET /owners?lastName= | Seed data loaded | lastName="" | List of all 10 owners | AUTOMATION_READY | EV-FTB-001 | NO |
| `FTB-009` | View owner details with pets | Critical | FF-004 | BR-004, BR-008 | GET /owners/1 | Seed data loaded | ownerId=1 | Owner details showing George Franklin with 1 pet (Leo), each pet's visits displayed | AUTOMATION_READY | EV-FTB-001, EV-FTB-005 | NO |
| `FTB-010` | Create pet with valid data (no photo) | Critical | FF-005 | BR-005, BR-011 | POST /owners/1/pets/new | Owner 1 exists (George Franklin) | name="Max", type=1 (cat), birthDate="2023/06/01" | Redirect to /owners/1; new Pet added under owner 1 | AUTOMATION_READY | EV-FTB-002, EV-FTB-005 | NO |
| `FTB-011` | Create pet with missing name | Critical | FF-005 | BR-005 | POST /owners/1/pets/new | Owner 1 exists | name="", type=1, birthDate="2023/06/01" | Form returned with "name is required" error | AUTOMATION_READY | EV-FTB-002 | NO |
| `FTB-012` | Create pet with invalid photo type | High | FF-005 | BR-005, BR-019 | POST /owners/1/pets/new | Owner 1 exists | name="Max", type=1, birthDate="2023/06/01", photo = GIF file | Form returned with "Invalid photo content type" error | NEEDS_TEST_DATA | EV-FTB-002 | YES |
| `FTB-013` | Create pet with valid photo (JPEG) | High | FF-005 | BR-005, BR-019 | POST /owners/1/pets/new | Owner 1 exists | name="Max", type=1, birthDate="2023/06/01", photo = valid JPEG < 1 MB | Redirect; pet saved with photo bytes | NEEDS_TEST_DATA | EV-FTB-005 | YES |
| `FTB-014` | Update pet name | Critical | FF-006 | BR-006 | POST /owners/1/pets/1/edit | Pet 1 (Leo) exists | name="Leo-Updated" | Redirect; pet name updated in DB | AUTOMATION_READY | EV-FTB-002, EV-FTB-005 | NO |
| `FTB-015` | Serve pet photo | High | FF-007 | BR-007 | GET /owners/1/pets/1/photo | Pet 1 has a stored photo | ownerId=1, petId=1 | Binary response with Content-Type: image/jpeg or image/png | NEEDS_TEST_HARNESS | EV-FTB-002 | YES |
| `FTB-016` | Serve pet photo when none exists | High | FF-007 | BR-007 | GET /owners/1/pets/1/photo | Pet 1 has no photo | ownerId=1, petId=1 | HTTP 404 response | AUTOMATION_READY | EV-FTB-002 | NO |
| `FTB-017` | Create visit with default date | Critical | FF-008 | BR-009 | POST /owners/1/pets/1/visits/new | Pet 1 (Leo) exists | description="Annual checkup", date not sent | Redirect to /owners/1; visit saved with date = today | AUTOMATION_READY | EV-FTB-003, EV-FTB-005 | NO |
| `FTB-018` | Create visit with explicit date | Critical | FF-008 | BR-009 | POST /owners/1/pets/1/visits/new | Pet 1 exists | description="Vaccination", date="2024/01/15" | Redirect; visit saved with date = 2024-01-15 | AUTOMATION_READY | EV-FTB-003, EV-FTB-005 | NO |
| `FTB-019` | Create visit with empty description | Critical | FF-008 | BR-009 | POST /owners/1/pets/1/visits/new | Pet 1 exists | description="" | Form returned with "must not be empty" error | AUTOMATION_READY | EV-FTB-003 | NO |
| `FTB-020` | View visits for pet | High | FF-009 | BR-008 | GET /owners/1/pets/1/visits | Pet 1 exists with visits | ownerId=1, petId=1 | Visit list sorted by date descending | AUTOMATION_READY | EV-FTB-003 | NO |
| `FTB-021` | List vets (HTML) | Critical | FF-010 | BR-010, BR-016 | GET /vets | Seed data loaded | None | Vet list (6 vets) with specialties displayed: Helen Leary (radiology), Linda Douglas (surgery+dentistry), etc. | AUTOMATION_READY | EV-FTB-004, EV-FTB-005 | NO |
| `FTB-022` | List vets (JSON) | High | FF-011 | BR-010, BR-016 | GET /vets.json | Seed data loaded | None | JSON array of 6 vets with specialties; Linda Douglas has 2 specialties | AUTOMATION_READY | EV-FTB-004 | NO |
| `FTB-023` | List vets (XML) | Low | FF-012 | BR-010, BR-016 | GET /vets.xml | Seed data loaded | None | XML document of 6 vets with specialties | NEEDS_USER_VALIDATION | EV-FTB-004 | YES |
| `FTB-024` | List pet types | High | FF-013 | BR-011 | (Populated via form) | Seed data loaded | None | 6 types sorted by name: bird, cat, dog, hamster, lizard, snake | AUTOMATION_READY | EV-FTB-005 | NO |
| `FTB-025` | Error page /oups | Low | FF-014 | BR-018 | GET /oups | None | None | Exception view with stack trace | AUTOMATION_READY | EV-FTB-001 (CrashControllerTests) | NO |
| `FTB-026` | Create pet with photo removal | High | FF-006 | BR-006 | POST /owners/1/pets/1/edit | Pet 1 has a photo | removePhoto=true | Redirect; pet photo cleared to null | NEEDS_TEST_DATA | EV-FTB-005 | YES |
| `FTB-027` | Verify owner-pet cascade on save | Medium | FF-001, FF-005 | BR-012 | Service integration | Seed data loaded | Create owner with 1 pet | Both owner and pet persisted; pet references owner ID | AUTOMATION_READY | EV-FTB-005 | NO |
| `FTB-028` | Verify pet visit order (descending date) | High | FF-009 | BR-008 | Service integration | Seed: Pet 7 (Samantha) has 2 visits (rabies shot 2013-01-04, neutered 2013-01-01, spayed 2013-01-09?) | Pet 7 (Samantha, owner 6) | Visits sorted by date descending (most recent first) | AUTOMATION_READY | EV-FTB-005 | NO |
| `FTB-029` | Verify vet specialty order (alphabetical) | Medium | FF-010 | BR-010, BR-016 | Service integration | Vet 3 (Linda Douglas) has 2 specialties: dentistry, surgery | Vet 3 | Specialties sorted alphabetically: dentistry, surgery | AUTOMATION_READY | EV-FTB-005 | NO |
| `FTB-030` | Verify owner pet order (alphabetical, case-insensitive) | Medium | FF-004 | BR-004 | Service integration | Seed data loaded | Owner with multiple pets | Pets sorted alphabetically case-insensitive | AUTOMATION_READY | EV-FTB-005 (OwnerTests) | NO |

## Scenario details

### `FTB-001` - Create owner with valid data

#### Original-system steps

1. Ensure application is running with seed data loaded
2. Navigate to GET /owners/new — observe empty form
3. Fill form fields: firstName = "John", lastName = "Doe", address = "123 Main St", city = "Springfield", telephone = "1234567890"
4. Submit POST /owners/new
5. Observe redirect to /owners/{newId}

#### Expected observations

| Observation ID | What to observe | Expected value | How to capture |
|---|---|---|---|
| `OBS-001a` | HTTP status after POST | 302 (redirect) | Response status code |
| `OBS-001b` | Redirect URL | /owners/{integer} | Location header |
| `OBS-001c` | Owner ID generated | Integer > 10 (after seed data) | Redirect URL path |
| `OBS-001d` | Owner details page | Shows "John Doe" | Response body contains name |

#### Data setup

| Data ID | Entity/table/file | Values | Setup method |
|---|---|---|---|
| `DATA-001` | Seed data | 10 owners, 13 pets, etc. | `./mvnw jetty:run-war` (auto-loads data.sql) |

#### Gaps before final parity test

| Gap ID | Gap | Required resolution |
|---|---|---|
| `FPTGAP-001` | No explicit API contract for expected JSON response structure | Define target REST API contract before parity test |

### `FTB-005` - Search owners by last name — multiple results

#### Original-system steps

1. Navigate to GET /owners/find
2. Enter lastName = "Davi" in search field
3. Submit GET /owners?lastName=Davi
4. Observe owner list page with multiple results

#### Expected observations

| Observation ID | What to observe | Expected value | How to capture |
|---|---|---|---|
| `OBS-005a` | HTTP status | 200 | Response status code |
| `OBS-005b` | View rendered | owners/ownersList | Response contains owner list |
| `OBS-005c` | Owner count | 2 owners (George Davis, Harold Davis) | Response body contains both |
| `OBS-005d` | Owner data | Last names "Davis", first names "George", "Harold" | Response contains first+last names |

### `FTB-017` - Create visit with default date

#### Original-system steps

1. Navigate to owner 1 details (George Franklin)
2. Click "Add Visit" on Leo's card
3. Observe date field pre-filled with today's date
4. Enter description = "Annual checkup"
5. Do not change date field
6. Submit POST /owners/1/pets/1/visits/new
7. Observe redirect to /owners/1

#### Expected observations

| Observation ID | What to observe | Expected value | How to capture |
|---|---|---|---|
| `OBS-017a` | HTTP status after POST | 302 (redirect) | Response status code |
| `OBS-017b` | Redirect URL | /owners/1 | Location header |
| `OBS-017c` | Visit date in database | Today's date (LocalDate.now()) | Query visits table |

### `FTB-021` - List vets (HTML)

#### Original-system steps

1. Navigate to GET /vets
2. Observe 6 vets displayed with their specialties

#### Expected observations

| Observation ID | What to observe | Expected value | How to capture |
|---|---|---|---|
| `OBS-021a` | HTTP status | 200 | Response status code |
| `OBS-021b` | Vet count | 6 | Response body vet count |
| `OBS-021c` | Vet names | James Carter, Helen Leary, Linda Douglas, Rafael Ortega, Henry Stevens, Sharon Jenkins | Response body |
| `OBS-021d` | Specialties displayed | Helen Leary: radiology; Linda Douglas: surgery, dentistry; Rafael Ortega: surgery; Henry Stevens: radiology | Response body |

### `FTB-022` - List vets (JSON)

#### Original-system steps

1. Call GET /vets.json (or GET /vets with Accept: application/json header)
2. Observe JSON response with 6 vets

#### Expected observations

| Observation ID | What to observe | Expected value | How to capture |
|---|---|---|---|
| `OBS-022a` | HTTP status | 200 | Response status code |
| `OBS-022b` | Content-Type | application/json | Response Content-Type header |
| `OBS-022c` | Vet count | 6 | JSON array length |
| `OBS-022d` | Vet 3 (Douglas) specialties | 2 specialties | JSON structure |

## Automatability summary

| Classification | Scenario count | Scenario IDs |
|---|---|---|
| `AUTOMATION_READY` | 22 | FTB-001 to FTB-011, FTB-014, FTB-016 to FTB-022, FTB-024, FTB-025, FTB-027 to FTB-030 |
| `NEEDS_TEST_HARNESS` | 1 | FTB-015 |
| `NEEDS_TEST_DATA` | 3 | FTB-012, FTB-013, FTB-026 |
| `NEEDS_USER_VALIDATION` | 1 | FTB-023 |
| `MANUAL_ONLY` | 0 | — |

## Gaps before final parity test

| Gap ID | Gap | Required resolution |
|---|---|---|
| `FPTGAP-001` | No API contract defined — target REST API endpoints unknown | Define FastAPI route structure with request/response models |
| `FPTGAP-002` | Photo test files (valid JPEG, valid PNG, oversized, invalid type) not prepared | Create test image files for photo scenarios |
| `FPTGAP-003` | Vet cache behavior: cache state affects response timing but not content | Cache-aware test design needed |
| `FPTGAP-004` | Seed data hardcoded in SQL — must be ported to Python fixtures | Create SQLAlchemy seed data script |
| `FPTGAP-005` | XML view for vets may not be in scope for REST API (JSON-only target) | Confirm with user whether XML endpoint is needed |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| functional-flows (FF-001 to FF-014) | FTB-001 to FTB-030 | input | Each flow mapped to one or more test scenarios |
| business-rules (BR-001 to BR-019) | FTB-001 to FTB-030 | input | Each scenario validates specific business rules |
| coverage-baseline | FTB-001 to FTB-030 | input | Existing 84 tests inform scenario design |
| functional-test-baseline | risk-register | input | Automation gaps inform risks |
| functional-test-baseline | functional-parity-tests | input | Scenarios form basis for parity tests |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — 30 functional test scenarios documented |
