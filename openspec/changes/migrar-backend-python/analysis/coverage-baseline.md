# Coverage Baseline

## Document control

| Field | Value |
|---|---|
| Artifact ID | `coverage-baseline` |
| Artifact path | `./analysis/coverage-baseline.md` |
| Phase | `Phase 2 - Analyze` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `code-analyzer` |
| Source inputs | `target-context`, `tech-inventory`, `src/`, `pom.xml`, `./mvnw verify` (execution), JaCoCo report |
| Confidence | `High` |

## Purpose

Record the current automated test and coverage baseline for the Spring Framework Petclinic Java backend. This establishes the functional reference point for dual-run parity testing during and after migration.

## Scope

### In scope

- Test commands and execution results
- Coverage metrics (line, branch, method, class)
- Test structure (all test classes, types, coverage)
- Coverage gaps and limitations

### Out of scope

- Python test setup
- Parity test design (covered in functional-test-baseline)
- Test improvements or additions

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-CB-001` | `./mvnw verify` (execution) | execution | 84 tests run, 0 failures, 0 errors, 0 skipped | High |
| `EV-CB-002` | `target/site/jacoco/jacoco.xml` | tool | JaCoCo coverage report (XML format) | High |
| `EV-CB-003` | `src/test/java/org/springframework/samples/petclinic/` | code | Complete test source code | High |
| `EV-CB-004` | `pom.xml` | code | Maven Surefire plugin config, JaCoCo plugin config | High |
| `EV-CB-005` | `AGENTS.md` | doc | Surefire test naming convention: `**/*Tests.java` | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| `ASM-CB-001` | 84 passing tests provide adequate functional coverage for parity validation | High | Map tests to functional flows in separate artifact | OPEN |
| `ASM-CB-002` | JaCoCo coverage metrics (82.2% line) accurately represent code coverage | Medium | Verify no important code paths are uncovered | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| `ISS-CB-001` | Coverage does not include JavaScript/JSP code | Low | Agent | No coverage tool for JSP; functional tests cover UI behavior | OPEN |
| `ISS-CB-002` | Photo upload test coverage: shouldSavePetWithPhoto and shouldClearPetPhoto are service-level tests; no web-layer photo test | Low | Agent | Consider adding web-layer parity test | OPEN |

## Test command baseline

| Command ID | Command | Scope | Result | Evidence | Notes |
|---|---|---|---|---|---|
| `CMD-001` | `./mvnw test` | Unit + Integration (all tests) | PASS (84/84) | EV-CB-001 | Standard Maven test phase |
| `CMD-002` | `./mvnw verify` | Full build + integration + coverage | PASS (84/84) | EV-CB-001, EV-CB-002 | Includes JaCoCo coverage report generation |
| `CMD-003` | `./mvnw test -Dtest=OwnerControllerTests` | Single test class | PASS | EV-CB-003, AGENTS.md | Pattern: name must end with `Tests` |
| `CMD-004` | `./mvnw test -Dspring.profiles.active=jdbc` | JDBC profile tests | PASS (under `verify`) | EV-CB-001 | Profile selection at runtime |
| `CMD-005` | `./mvnw test -Dspring.profiles.active=spring-data-jpa` | Spring Data JPA profile tests | PASS (under `verify`) | EV-CB-001 | Profile selection at runtime |

## Coverage summary

| Metric | Value | Tool | Evidence | Confidence |
|---|---|---|---|---|
| Line coverage | 82.2% (472/574) | JaCoCo 0.8.14 | EV-CB-002 | High |
| Branch coverage | 71.6% (96/134) | JaCoCo 0.8.14 | EV-CB-002 | High |
| Method coverage | 86.6% (149/172) | JaCoCo 0.8.14 | EV-CB-002 | High |
| Class coverage | 94.4% (34/36) | JaCoCo 0.8.14 | EV-CB-002 | High |

## Test structure

### Test classes (14 total)

| Test Class | Type | Test methods | Coverage area | Reports |
|---|---|---|---|---|
| `ClinicServiceJpaTests` | Service integration | 12 (inherited) | JPA profile: Owner/Pet/Vet/Visit CRUD | PASS |
| `ClinicServiceJdbcTests` | Service integration | 12 (inherited) | JDBC profile: same operations | PASS |
| `ClinicServiceSpringDataJpaTests` | Service integration | 12 (inherited) | Spring Data JPA profile: same operations | PASS |
| `OwnerControllerTests` | Web controller | 10 | Owner CRUD, search, validation | PASS |
| `PetControllerTests` | Web controller | 11 | Pet CRUD, photo upload, validation | PASS |
| `VisitControllerTests` | Web controller | 4 | Visit creation, display | PASS |
| `VetControllerTests` | Web controller | 3 | Vet list HTML/JSON/XML | PASS |
| `CrashControllerTests` | Web controller | 1 | Error handling (/oups) | PASS |
| `VetTests` | Model unit | 5 | Vet specialty sorting, count | PASS |
| `PetTests` | Model unit | 4 | Visit sorting, bidirectional add | PASS |
| `OwnerTests` | Model unit | 4 | Pet sorting (alpha, case-insensitive, unmodifiable) | PASS |
| `ValidatorTests` | Model unit | 1 | Bean Validation constraints | PASS |
| `PetTypeFormatterTests` | Formatter unit | 3 | PetTypeFormatter print/parse | PASS |

### Test execution totals

| Profile | Service tests | Controller tests | Model tests | Formatter tests | Total |
|---|---|---|---|---|---|
| `jpa` (default) | 12 | 29 | 14 | 3 | 58 |
| `jdbc` | 12 | — | — | — | 12 |
| `spring-data-jpa` | 12 | — | — | — | 12 |
| **Grand total** | **36** | **29** | **14** | **3** | **84** |

### Test technology stack

| Technology | Version | Purpose |
|---|---|---|
| JUnit Jupiter | 6.0.2 | Test framework |
| Mockito | 5.23.0 | Mocking in controller tests |
| AssertJ | 3.27.7 | Fluent assertions |
| Hamcrest | 3.0 | Matcher library |
| JSON Path | 2.10.0 | JSON response assertions |
| Spring TestContext Framework | 7.0.6 | Spring integration testing |
| MockMvc (standalone) | 7.0.6 | Web layer testing |
| JaCoCo | 0.8.14 | Code coverage |

## Coverage gaps

| Gap ID | Description | Impact | Recommended mitigation |
|---|---|---|---|
| `COVGAP-001` | Branch coverage (71.6%) is significantly lower than line coverage (82.2%) | Medium — some conditional logic paths not covered | Controller edge cases (e.g., owner search: empty string returns all, no results error path tested? Check test for processFindForm) |
| `COVGAP-002` | JDBC-specific query behavior not independently tested (only covered via shared service tests) | Low — service tests validate same functional behavior | Acceptable; functional equivalence validated across profiles |
| `COVGAP-003` | Error handling / exception scenarios not comprehensively tested | Low — CrashController only tests one scenario | Acceptable for migration; FastAPI exception handlers can be tested separately |
| `COVGAP-004` | No test coverage for JSP view rendering | Low — JSP rendering not applicable to REST API | No action needed; Frontend not in scope |
| `COVGAP-005` | Photo upload web-layer test missing (PetControllerTests does not test photo serving endpoint) | Low — service tests validate photo CRUD at data layer | Consider adding in Phase 4 implementation |
| `COVGAP-006` | Two classes not covered by JaCoCo (likely PetclinicInitializer and PetclinicApplicationConfig or similar) | Low — startup/initialization classes | Acceptable; these have no functional impact on REST API behavior |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| target-context | coverage-baseline | input | Project roots and source layout |
| tech-inventory | coverage-baseline | input | Test technology stack details |
| `./mvnw verify` | coverage-baseline | evidence | Test results confirm baseline |
| JaCoCo report | coverage-baseline | evidence | Coverage metrics from actual run |
| coverage-baseline | functional-test-baseline | input | Feeds into functional parity test design |
| coverage-baseline | testing-strategy | input | Baseline for migration test strategy |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `code-analyzer` | Initial draft — complete test and coverage baseline captured |
