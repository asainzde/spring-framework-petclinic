# Functional Flows

## Document control

| Field | Value |
|---|---|
| Artifact ID | `functional-flows` |
| Artifact path | `./analysis/functional-flows.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `findings`, `business-rules`, `src/main/java/org/springframework/samples/petclinic/web/`, `src/test/java/` |
| Confidence | `High` |

## Purpose

Document the functional flows observed in the original Spring Framework Petclinic application. These flows define the behavioral contract that the Python/FastAPI target must satisfy.

## Scope

### In scope

- All user-facing functional flows (owner management, pet management, visit management, vet listing)
- Actors, entry points (HTTP endpoints), steps, outputs
- Protected business rules and components per flow
- Alternative and error paths

### Out of scope

- Non-functional flows (caching, JMX, startup)
- Internal-only flows (ORM cascade behavior, which is covered by data integrity rules)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-FF-001` | OwnerController.java | code | Owner CRUD + search HTTP endpoints | High |
| `EV-FF-002` | PetController.java | code | Pet CRUD + photo HTTP endpoints | High |
| `EV-FF-003` | VisitController.java | code | Visit creation HTTP endpoints | High |
| `EV-FF-004` | VetController.java | code | Vet listing HTTP endpoints (HTML, JSON, XML) | High |
| `EV-FF-005` | ClinicServiceImpl.java | code | Service layer delegation | High |
| `EV-FF-006` | OwnerControllerTests.java | test | 10 test cases covering owner flows | High |
| `EV-FF-007` | PetControllerTests.java | test | 11 test cases covering pet flows | High |
| `EV-FF-008` | VisitControllerTests.java | test | 4 test cases covering visit flows | High |
| `EV-FF-009` | VetControllerTests.java | test | 3 test cases covering vet flows | High |
| `EV-FF-010` | BR-001 through BR-019 | analysis | Business rules protected by each flow | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-FF-001` | All functional flows are captured; no hidden flows exist | High | Review with business stakeholder in Phase 3 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-FF-001` | The "welcome" page (root / mapped to welcome view) is a simple static page — no business logic to migrate | Low | Agent | Confirm whether / endpoint should return API root with links | OPEN |

## Functional flows

| Flow ID | Name | Actor | Entry point | Steps (summary) | Output | Business rules | Components | Evidence | Criticality | Needs validation |
|---|---|---|---|---|---|---|---|---|---|---|
| `FF-001` | Owner creation | Admin/User | GET/POST /owners/new | 1. Show empty form. 2. Validate and submit. 3. Redirect to owner details. | New Owner record, redirect to /owners/{id} | BR-001 | CMP-001, CMP-002, CMP-003, CMP-008 | EV-FF-001, EV-FF-006 | Critical | YES |
| `FF-002` | Owner update | Admin/User | GET/POST /owners/{ownerId}/edit | 1. Show pre-filled form. 2. Validate and submit. 3. Redirect to owner details. | Updated Owner record, redirect to /owners/{ownerId} | BR-002 | CMP-001, CMP-002, CMP-003, CMP-008 | EV-FF-001, EV-FF-006 | Critical | YES |
| `FF-003` | Owner search by last name | Admin/User | GET /owners/find, GET /owners?lastName= | 1. Show search form. 2. Submit lastName. 3. Based on results count: 0=error, 1=redirect, many=list. | Owner list or redirect to details | BR-003 | CMP-001, CMP-002, CMP-003, CMP-005, CMP-006 | EV-FF-001, EV-FF-006 | Critical | YES |
| `FF-004` | Owner details view | Admin/User | GET /owners/{ownerId} | 1. Load owner with pets. 2. Display details. | Owner details page with sorted pets list | BR-004, BR-008 | CMP-001, CMP-002, CMP-003 | EV-FF-001, EV-FF-006 | Critical | YES |
| `FF-005` | Pet creation | Admin/User | GET/POST /owners/{ownerId}/pets/new | 1. Show form with type dropdown. 2. Validate and submit (optional photo). 3. Redirect to owner. | New Pet record under owner, redirect to /owners/{ownerId} | BR-005, BR-011, BR-019 | CMP-001, CMP-002, CMP-003, CMP-021, CMP-022 | EV-FF-002, EV-FF-007 | Critical | YES |
| `FF-006` | Pet update | Admin/User | GET/POST /owners/{ownerId}/pets/{petId}/edit | 1. Show pre-filled form. 2. Validate and submit (optional photo change/removal). 3. Redirect to owner. | Updated Pet record, redirect to /owners/{ownerId} | BR-006, BR-019 | CMP-001, CMP-002, CMP-003, CMP-021, CMP-022 | EV-FF-002, EV-FF-007 | Critical | YES |
| `FF-007` | Pet photo serving | Browser | GET /owners/{ownerId}/pets/{petId}/photo | 1. Load pet. 2. Return photo bytes with content type. | Binary photo (JPEG/PNG) or 404 | BR-007 | CMP-001, CMP-003 | EV-FF-002 | High | YES |
| `FF-008` | Visit creation | Admin/User | GET/POST /owners/{ownerId}/pets/{petId}/visits/new | 1. Show visit form (date defaults to today). 2. Validate and submit. 3. Redirect to owner. | New Visit record, redirect to /owners/{ownerId} | BR-009, BR-008 | CMP-001, CMP-002, CMP-003 | EV-FF-003, EV-FF-008 | Critical | YES |
| `FF-009` | Visit list for pet | Admin/User | GET /owners/{ownerId}/pets/{petId}/visits | 1. Load pet with visits. 2. Display visits sorted by date descending. | Visit list sorted by date desc | BR-008 | CMP-001, CMP-003 | EV-FF-003 | High | YES |
| `FF-010` | Vet list (HTML) | Any visitor | GET /vets | 1. Load all vets with specialties (cached). 2. Display vet list HTML. | Vet list with sorted specialties | BR-010, BR-016 | CMP-001, CMP-002, CMP-003, CMP-012 | EV-FF-004, EV-FF-009 | High | YES |
| `FF-011` | Vet list (JSON) | API client | GET /vets.json | 1. Load all vets with specialties (cached). 2. Return JSON. | Vet list as JSON | BR-010, BR-016 | CMP-001, CMP-002, CMP-003, CMP-012 | EV-FF-004, EV-FF-009 | Medium | YES |
| `FF-012` | Vet list (XML) | API client | GET /vets.xml | 1. Load all vets with specialties (cached). 2. Return XML via JAXB. | Vet list as XML | BR-010, BR-016 | CMP-001, CMP-002, CMP-003, CMP-012 | EV-FF-004, EV-FF-009 | Low | YES |
| `FF-013` | Pet type listing | System (used by UI) | (Populated as form dropdown on pet create/edit) | 1. Load all pet types sorted by name. 2. Make available as model attribute. | PetType list sorted by name | BR-011 | CMP-001, CMP-002, CMP-003, CMP-005 | EV-FF-002 | High | YES |
| `FF-014` | Error demonstration | Developer | GET /oups | 1. Trigger RuntimeException. 2. Catch via SimpleMappingExceptionResolver. 3. Render exception view. | Exception view page | BR-018 | CMP-003 (CrashController) | EV-FF-001 (CrashController.java) | Low | NO |

## Flow details

### `FF-001` - Owner creation

#### Preconditions

- User has access to the owner creation form (no authentication required)

#### Main path

1. User navigates to GET /owners/new — system returns empty owner creation form (`owners/createOrUpdateOwnerForm`)
2. User fills in: firstName, lastName, address, city, telephone
3. User submits POST /owners/new
4. System validates: all fields required, telephone must be digits (max 10), id binding prevented
5. System saves new Owner (via ClinicServiceImpl.saveOwner → OwnerRepository.save)
6. System generates unique ID (IDENTITY generation)
7. System redirects to GET /owners/{newOwnerId} (owner details page)

#### Alternative paths

| Path ID | Condition | Steps | Expected result |
|---|---|---|---|
| `ALT-001` | Validation fails | Step 4 rejects submission | Return form with validation error messages; status=200 |

#### Error paths

| Error ID | Trigger | Expected behavior | Evidence |
|---|---|---|---|
| `ERR-001` | Database constraint violation | Spring exception translation; transaction rollback | EV-FF-005 |

### `FF-003` - Owner search by last name

#### Preconditions

- User has access to search form

#### Main path

1. User navigates to GET /owners/find — system returns empty search form (`owners/findOwners`)
2. User enters lastName (e.g., "Davis")
3. User submits GET /owners?lastName=Davis
4. System queries OwnerRepository.findByLastName("Davis") — prefix match (LIKE 'Davis%')
5. Result count: 2 matches (George Davis, Harold Davis)
6. System displays owner list (`owners/ownersList`)

#### Alternative paths

| Path ID | Condition | Steps | Expected result |
|---|---|---|---|
| `ALT-003a` | lastName is empty | Controller defaults to empty string; repository returns ALL owners | List of all 10 owners |
| `ALT-003b` | Exactly 1 result found | Step 4 returns 1 match; controller redirects | Redirect to /owners/{id} |
| `ALT-003c` | 0 results found | Step 4 returns empty collection; controller adds "notFound" error | Search form displayed with error message |

#### Error paths

| Error ID | Trigger | Expected behavior | Evidence |
|---|---|---|---|
| `ERR-003` | Database error | Transaction rollback; exception handler returns error view | EV-FF-001 |

### `FF-005` - Pet creation

#### Preconditions

- Owner exists for the given ownerId
- Pet types are loaded as form dropdown

#### Main path

1. User navigates to GET /owners/{ownerId}/pets/new — system returns pet creation form with type dropdown (`pets/createOrUpdatePetForm`)
2. User fills in: name, birthDate (yyyy/MM/dd), selects type from dropdown
3. User optionally selects photo (JPEG or PNG, max 1 MB)
4. User submits POST /owners/{ownerId}/pets/new
5. System validates via PetValidator: name required, type required (if new), birthDate required
6. System validates photo: content type must be image/jpeg or image/png, size <= 1 MB
7. System saves Pet (via ClinicServiceImpl.savePet → PetRepository.save)
8. System redirects to GET /owners/{ownerId}

#### Alternative paths

| Path ID | Condition | Steps | Expected result |
|---|---|---|---|
| `ALT-005a` | No photo | Steps 3-6 skip photo validation; pet saved without photo | Success |
| `ALT-005b` | Validation fails | Step 5 or 6 rejects submission | Return form with errors |
| `ALT-005c` | Invalid photo type | User uploads GIF; step 6 rejects | Form error: "Invalid photo content type" |
| `ALT-005d` | Photo too large | User uploads file > 1 MB; step 6 rejects | Form error: "Photo file too large" |
| `ALT-005e` | removePhoto flag set | (Only on update) Photo cleared from pet record | Success |

### `FF-008` - Visit creation

#### Preconditions

- Owner and Pet exist for the given IDs

#### Main path

1. User navigates to GET /owners/{ownerId}/pets/{petId}/visits/new — system creates new Visit with date defaulting to today, returns form (`pets/createOrUpdateVisitForm`)
2. User fills in: description (required); date pre-filled with today but editable
3. User submits POST /owners/{ownerId}/pets/{petId}/visits/new
4. System validates: description required, date (if provided) valid format
5. System saves Visit (via ClinicServiceImpl.saveVisit → VisitRepository.save)
6. System redirects to GET /owners/{ownerId}

### `FF-010` - Vet list (HTML)

#### Preconditions

- None (publicly accessible)

#### Main path

1. User navigates to GET /vets
2. System checks vets cache (Caffeine cache named "vets")
3. Cache miss: System loads all vets with specialties from database
4. Cache populated for subsequent requests
5. System renders vet list view (`vets/vetList`) with specialties displayed per vet
6. Specialties sorted alphabetically, case-insensitive

#### Alternative paths

| Path ID | Condition | Steps | Expected result |
|---|---|---|---|
| `ALT-010a` | Cache hit | Step 2 returns cached data | Skip DB load; serve from cache |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| findings (controller analysis) | functional-flows | input | HTTP endpoints extracted from controllers |
| business-rules | functional-flows | input | Business rules protected by each flow |
| test cases | functional-flows | evidence | Test coverage confirms flow behavior |
| functional-flows | functional-test-baseline | input | Each flow becomes a baseline test scenario |
| functional-flows | api-contract | input | Flow entry points define API surface |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — 14 functional flows documented |
