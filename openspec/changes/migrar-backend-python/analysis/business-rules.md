# Business Rules Analysis

## Document control

| Field | Value |
|---|---|
| Artifact ID | `business-rules` |
| Artifact path | `./analysis/business-rules.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `findings`, `target-context`, `src/main/java/`, `src/test/java/`, `AGENTS.md` |
| Confidence | `High` |

## Purpose

Extract and describe business rules inferred from code, tests, configuration, and seed data in the Spring Framework Petclinic application. These rules must be preserved in the Python/FastAPI target.

## Scope

### In scope

- All business rules embedded in controllers, service layer, entities, and repository implementations
- Validation rules (Bean Validation and custom validators)
- Sorting/ordering rules for entity collections
- Search/filter rules
- Photo upload rules
- Data integrity rules (cascades, relationships, constraints)
- Default values and date handling
- Seed/reference data

### Out of scope

- Technical implementation details
- UI/UX rules for JSP rendering
- Development workflow rules

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-BR-001` | OwnerController.java | code | Owner CRUD, search, validation logic | High |
| `EV-BR-002` | PetController.java + PetValidator.java | code | Pet CRUD, photo upload, validation | High |
| `EV-BR-003` | VisitController.java | code | Visit creation, default date | High |
| `EV-BR-004` | VetController.java | code | Vet list endpoint | High |
| `EV-BR-005` | ClinicServiceImpl.java | code | Service layer transactions + caching | High |
| `EV-BR-006` | Owner.java, Pet.java, Vet.java, Visit.java, PetType.java, Specialty.java | code | Entity definitions, relationships, constraints | High |
| `EV-BR-007` | OwnerTests.java, PetTests.java, VetTests.java | code | Entity behavioral tests | High |
| `EV-BR-008` | data.sql (H2) | code | Seed/reference data | High |
| `EV-BR-009` | FND-014 through FND-039 | findings | Findings pertaining to business rules | High |
| `EV-BR-010` | mvc-core-config.xml | config | Exception handling, multipart config | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-BR-001` | All business rules are captured in code (no external business specification exists) | High | Confirm with user/business stakeholder in Phase 3 | OPEN |
| `ASM-BR-002` | Seed data (10 owners, 13 pets, 6 vets, etc.) is reference data for parity testing | Low | Verify seed data consistency in Phase 3 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-BR-001` | Photo upload MAX_PHOTO_SIZE = 1048576 (1 MB); this is a hard-coded constant — should it be configurable? | Low | User | Confirm if configurable size is needed | OPEN |
| `ISS-BR-002` | Visit date defaults to LocalDate.now() — should this always be current date or configurable? | Low | User | Confirm default date behavior | OPEN |

## Business rules

| Rule ID | Name | Status | Business description | Actor | Trigger | Inputs | Validations | Outputs | Side effects | Exceptions | Evidence | Confidence | Needs Phase 3 validation |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `BR-001` | Owner creation | CONFIRMED | A new owner can be created with firstName, lastName, address, city, and telephone. The system assigns a unique ID automatically. | User (via UI) | User submits owner creation form | firstName, lastName, address, city, telephone | firstName: @NotEmpty; lastName: @NotEmpty; address: @NotEmpty; city: @NotEmpty; telephone: @NotEmpty, @Digits(integer=10, fraction=0) — must be numeric, max 10 digits. The `id` field cannot be submitted (security: @InitBinder disallows it). | Persistent Owner record with generated ID; redirect to /owners/{id} | None | Validation errors return form with error messages | EV-BR-001, EV-BR-006, FND-023 | High | YES |
| `BR-002` | Owner update | CONFIRMED | An existing owner can be updated. All fields (firstName, lastName, address, city, telephone) are editable. The ID cannot be changed. | User (via UI) | User submits owner edit form | ownerId, firstName, lastName, address, city, telephone | Same as BR-001 | Updated Owner record; redirect to /owners/{ownerId} | None | Validation errors return form with error messages | EV-BR-001, EV-BR-006 | High | NO |
| `BR-003` | Owner search by last name | CONFIRMED | Users can search owners by last name. The search performs a prefix match (LIKE 'lastName%'). An empty search string returns ALL owners. | User (via UI) | User fills last name field in search form | lastName (optional, defaults to empty string) | None | Collection of matching Owner records | None | If 0 results: return form with "notFound" error message. If exactly 1 result: auto-redirect to owner details page. If multiple results: display owner list. | EV-BR-001, FND-014, FND-015, FND-016, FND-017 | High | YES |
| `BR-004` | Owner details display | CONFIRMED | Display owner details including all owned pets. Pets are sorted alphabetically, case-insensitive. Each pet shows ID, name, birth date, type, and associated visits. | User (via UI) | User navigates to owner details | ownerId | Owner must exist | Owner details page with pet list | None | 404 if owner not found? (handled by controller — returns null) | EV-BR-001, EV-BR-006, EV-BR-007, FND-019 | High | YES |
| `BR-005` | Pet creation under owner | CONFIRMED | A pet can be created under an existing owner. Required fields: name, type. Birth date is required (via PetValidator). Optional fields: photo (JPEG/PNG, max 1 MB). New pet is added via bidirectional association (pet.setOwner, owner.addPet). | User (via UI) | User submits pet creation form from owner page | ownerId, name, birthDate, type, photo (optional) | name: required (PetValidator); type: required if pet is new (type id must be from valid types list); birthDate: required; photo: if provided, must be JPEG or PNG, max 1 MB. Photo and photoContentType fields cannot be directly bound (security). | Persistent Pet with generated ID, associated with owner; redirect to /owners/{ownerId} | Pet added to owner's pet collection | Validation errors return form with error messages | EV-BR-002, EV-BR-006, FND-022, FND-036 | High | YES |
| `BR-006` | Pet update | CONFIRMED | An existing pet's details can be updated. Fields: name, birthDate, type, photo. Photo can be removed explicitly via removePhoto flag. | User (via UI) | User submits pet edit form | ownerId, petId, name, birthDate, type, photo (optional), removePhoto (optional) | Same as BR-005 for pet fields | Updated Pet record; redirect to /owners/{ownerId} | Photo can be removed or replaced | Validation errors return form with error messages | EV-BR-002 | High | NO |
| `BR-007` | Pet photo serving | CONFIRMED | A pet's photo can be served as binary content with appropriate content type (image/jpeg or image/png). If no photo exists, returns HTTP 404. | User (via browser) | Request to /owners/{ownerId}/pets/{petId}/photo | ownerId, petId | None | Binary photo with Content-Type header or 404 | None | 404 if no photo stored | EV-BR-002, FND-024 | High | YES |
| `BR-008` | Pet visit display | CONFIRMED | A pet's visits are displayed sorted by date in descending order (most recent first). Each visit shows: date and description. | User (via UI) | User views pet or owner details | petId | None | List of Visit records sorted by date descending | None | No visits: empty list returned | EV-BR-003, EV-BR-006, EV-BR-007, FND-018 | High | YES |
| `BR-009` | Visit creation | CONFIRMED | A new visit can be added for a pet. The visit date defaults to today if not provided. The description is required. Visit is insert-only (no update supported). | User (via UI) | User submits visit creation form | ownerId, petId, date (optional, defaults to today), description | description: @NotEmpty; date: optional, defaults to LocalDate.now() | Persistent Visit with generated ID; redirect to /owners/{ownerId} | Visit added to pet's visit collection | Validation errors return form with error messages | EV-BR-003, EV-BR-006, FND-021, FND-038 | High | YES |
| `BR-010` | Vet list with specialties | CONFIRMED | All veterinarians (vets) can be listed with their specialties. Specialties are sorted alphabetically, case-insensitive. The list is cached for performance (Caffeine cache named "vets"). | User (via UI/API) | User navigates to vets page or calls /vets, /vets.json, /vets.xml | None | None | Collection of Vet records with specialized specialties | Cache populated on first call | Cache miss triggers database load | EV-BR-004, EV-BR-005, EV-BR-006, FND-008, FND-020, FND-032 | High | YES |
| `BR-011` | Pet type listing | CONFIRMED | Available pet types can be listed. Types are sorted alphabetically by name. | User (via UI) | User creates/edits a pet (type dropdown) | None | None | Collection of PetType records sorted by name | None | No types: empty list (but seed data ensures types exist) | EV-BR-002, EV-BR-006, FND-011 (PetTypeFormatter) | High | YES |
| `BR-012` | Owner-pet data integrity (cascade) | CONFIRMED | When an owner is persisted, all their pets and visits are cascade-persisted. Deleting an owner cascades to pets and visits. Orphan removal: if a pet is removed from owner's pet collection and persisted, it is deleted. | System (ORM) | Any owner/pet/visit persistence operation | Owner with pets | Pets must be associated with owner; visits must be associated with pet | None (internal integrity) | Cascade operations (PERSIST, MERGE, REMOVE, REFRESH, DETACH) propagate to pets and visits | Constraint violations from database (FK violations) | EV-BR-006 (Owner: CascadeType.ALL, Pet: CascadeType.ALL), FND-026 | High | YES |
| `BR-013` | Telephone format | CONFIRMED | Owner telephone must be numeric (digits only), with a maximum of 10 digits. No fractional part. | User (via UI) | Owner creation/update | telephone | @Digits(integer=10, fraction=0) | Persistent Owner | None | Validation error: "numeric value out of bounds" | EV-BR-006, FND-023 | High | YES |
| `BR-014` | Pet name uniqueness (per owner, case-insensitive) | INFERRED | A pet's name should be unique within the same owner (case-insensitive). The `getPet(String name)` method performs case-insensitive lookup, but there is no explicit database unique constraint. | System | Adding/updating a pet under an owner | ownerId, petName | Case-insensitive name match via Owner.getPet() | Potentially duplicate pet names allowed | None | No explicit enforcement at DB level; enforced via getPet lookup (validation exists in original Petclinic but may allow duplicates in JDBC path) | EV-BR-006 (Owner.getPet), EV-BR-007 (OwnerTests) | Medium | YES |
| `BR-015` | Seed reference data | CONFIRMED | The application comes with predefined reference data: 6 pet types (cat, dog, lizard, snake, bird, hamster), 3 specialties (radiology, surgery, dentistry), and initial vets, owners, pets, and visits. This data is loaded at application startup. | System (startup) | Application startup | SQL data scripts | None | Pre-populated database with reference data | None | Script execution errors at startup | EV-BR-008 | High | YES |
| `BR-016` | Vet specialties relationship (many-to-many) | CONFIRMED | A vet can have multiple specialties (e.g., Linda Douglas: surgery + dentistry). A specialty can belong to multiple vets. The many-to-many relationship is stored in a join table `vet_specialties`. | User (via data setup) | Viewing vets list | None | None | Vet with populated specialties list (EAGER fetched) | None | Vet with no specialties: empty list | EV-BR-006 (Vet: @ManyToMany with @JoinTable), FND-025 | High | YES |
| `BR-017` | Owner telephone uniqueness | INFERRED | There is no explicit constraint enforcing telephone uniqueness across owners. Multiple owners could theoretically share the same telephone number. | System | Owner creation/update | telephone | No uniqueness constraint | Duplicate telephones allowed | None | None | EV-BR-006 (Owner entity has no unique constraint on telephone) | High | YES |
| `BR-018` | Crash/error demonstration page | CONFIRMED | The application has a /oups endpoint that triggers a RuntimeException to demonstrate error handling behavior. The global exception handler (SimpleMappingExceptionResolver) catches it and renders the "exception" view. | User/Developer | Navigating to /oups | None | None | RuntimeException thrown, caught by handler, exception view rendered with stack trace info | Error page displayed | None | EV-BR-010, EV-BR-004 (CrashController) | High | YES |
| `BR-019` | Photo content type restriction | CONFIRMED | Only JPEG (image/jpeg) and PNG (image/png) content types are accepted for pet photos. Any other content type is rejected with a field error. The maximum file size is 1 MB (1,048,576 bytes). | User | Pet creation/update with photo upload | Uploaded file | Content type must be "image/jpeg" or "image/png"; file size <= 1048576 bytes | Rejected with error message if invalid | None | "Invalid photo content type" or "Photo file too large" error | EV-BR-002 (PetController.applyPhotoToModel), FND-022 | High | YES |

## Rule examples

| Rule ID | Positive example | Negative example | Boundary example |
|---|---|---|---|
| BR-001 | Create Owner: firstName="John", lastName="Doe", address="123 Main St", city="Springfield", telephone="1234567890" → Success | Create Owner: lastName="" → Error "must not be empty" | telephone="12345678901" (11 digits) → Error "numeric value out of bounds" |
| BR-003 | Search lastName="Dav" → Returns Davis, Davisson (prefix match) | Search lastName="xyz" → 0 results, error message displayed | Search lastName="" → Returns ALL owners |
| BR-005 | Pet: name="Rex", type="dog", birthDate="2023-01-15" → Success | Pet: type=null → Error "type is required for new pets" | Photo: 1,048,576 bytes (1 MB exactly) → Accept |
| BR-009 | Visit: date=null → defaults to today, description="Checkup" → Success | Visit: description="" → Error "must not be empty" | Visit: date set to any valid date → accepted |

## Ambiguous or conflicting rules

| Rule ID | Conflict or ambiguity | Evidence | Required validation |
|---|---|---|---|
| BR-014 | Pet name uniqueness: Owner.getPet() does case-insensitive lookup but there is no DB unique constraint on (owner_id, name). The original Petclinic might enforce uniqueness at the controller level but the JDBC path may not check it. | EV-BR-006 (Owner.getPet), EV-BR-002 | Validate whether pet name uniqueness per owner is actually enforced in all 3 repository implementations, and whether it should be enforced in the target |
| BR-017 | Telephone uniqueness: there is no explicit business requirement for unique telephones. This is likely an acceptable non-constraint. | EV-BR-006 | Confirm with user whether telephone should be unique |
| BR-010 | Vet list caching: @Cacheable("vets") with Caffeine. The cache behavior (TTL, eviction policy, max size) is not explicitly configured beyond the cache name. Default Caffeine behavior applies. | EV-BR-005 (tools-config.xml CaffeineCacheManager) | Validate expected cache behavior and configure Python caching accordingly |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| findings (FND-014 to FND-039) | business-rules | input | Business-related findings transformed into rules |
| src/main/java/ (entities, controllers, service) | business-rules | evidence | All rules derived from code analysis |
| src/test/java/ | business-rules | evidence | Tests confirm rule behavior |
| business-rules | functional-flows | input | Rules inform functional flows |
| business-rules | functional-test-baseline | input | Rules define what must be tested |
| business-rules | business-rules-validation | input | Rules needing confirmation go to Phase 3 |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — 19 business rules extracted |
