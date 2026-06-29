# Technical Inventory

## Document control

| Field | Value |
|---|---|
| Artifact ID | `tech-inventory` |
| Artifact path | `./discovery/tech-inventory.md` |
| Phase | `Phase 1 - Intake` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `target-context`, `code-analysis`, `AGENTS.md`, `pom.xml`, `pyproject.toml`, `src/` |
| Confidence | `High` |

## Purpose

Capture initial technical inventory for the Spring Framework Petclinic source (Java) and target (Python/FastAPI), without deep modernization analysis.

## Scope

### In scope

- Languages, frameworks, runtimes, build tools, dependency managers, test systems
- CI/CD signals and architecture signals
- Both source (Java) and target (Python) technology stacks

### Out of scope

- Deep code analysis (Phase 2)
- Feasibility or risk assessment (Phase 2)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-TI-001` | pom.xml | code | Maven build, dependencies, plugins, profiles | High |
| `EV-TI-002` | AGENTS.md | doc | Architecture description, commands, quirks | High |
| `EV-TI-003` | pyproject.toml | code | Python/FastAPI dependencies and configuration | High |
| `EV-TI-004` | src/main/java | code | Java source code structure | High |
| `EV-TI-005` | src/test/java | code | Java test code structure | High |
| `EV-TI-006` | .python-version | config | Python version requirement | High |
| `EV-TI-007` | src/main/webapp | code | JSP views, static resources | High |
| `EV-TI-008` | src/main/resources/spring/*.xml | code | Spring XML configuration files | High |
| `EV-TI-009` | user-answers | user | Target tech stack decisions | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| ASM-002 | SQLAlchemy ORM can fully model petclinic domain | Architecturally significant | Phase 2 analysis | OPEN |
| ASM-004 | Three repository impls consolidated into one SQLAlchemy ORM | Medium | Phase 2 analysis | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| ISS-004 | Repository consolidation feasibility | Medium | Agent | Analyze in Phase 2 | OPEN |
| ISS-005 | Python caching library choice | Low | Agent | Evaluate in Phase 2 | OPEN |

## Confidence level

`High` — source technology is well-documented in code and AGENTS.md; target technology is determined by explicit user decisions.

## Detected technologies

### Source (Java Spring Petclinic)

| Technology ID | Category | Name | Version | Evidence | Confidence |
|---|---|---|---|---|---|
| `TECH-SRC-001` | language | Java | 17+ | pom.xml, AGENTS.md | High |
| `TECH-SRC-002` | framework | Spring Framework (plain, no Boot) | 7.0.6 | pom.xml, AGENTS.md | High |
| `TECH-SRC-003` | framework | Spring MVC | 7.0.6 | pom.xml, AGENTS.md | High |
| `TECH-SRC-004` | framework | Spring Data JPA | 2025.1.2 | pom.xml | High |
| `TECH-SRC-005` | framework | Spring JDBC | 7.0.6 | pom.xml | High |
| `TECH-SRC-006` | framework | Spring ORM | 7.0.6 | pom.xml | High |
| `TECH-SRC-007` | framework | Spring AOP / AspectJ | 1.9.25.1 | pom.xml | High |
| `TECH-SRC-008` | orm | Hibernate ORM | 7.3.0.Final | pom.xml | High |
| `TECH-SRC-009` | validation | Hibernate Validator | 9.1.0.Final | pom.xml | High |
| `TECH-SRC-010` | build | Maven | 3.8.4+ | pom.xml | High |
| `TECH-SRC-011` | runtime | Jetty (servlet container) | 11.0.26 | pom.xml, AGENTS.md | High |
| `TECH-SRC-012` | database | H2 (default, in-memory) | 2.4.240 | pom.xml | High |
| `TECH-SRC-013` | database | HSQLDB | 2.7.4 | pom.xml | High |
| `TECH-SRC-014` | database | MySQL driver | 8.1.0 | pom.xml | High |
| `TECH-SRC-015` | database | PostgreSQL driver | 42.7.9 | pom.xml | High |
| `TECH-SRC-016` | caching | Caffeine | 3.2.3 | pom.xml, AGENTS.md | High |
| `TECH-SRC-017` | test | JUnit Jupiter | 6.0.2 | pom.xml | High |
| `TECH-SRC-018` | test | Mockito | 5.23.0 | pom.xml | High |
| `TECH-SRC-019` | test | AssertJ | 3.27.7 | pom.xml | High |
| `TECH-SRC-020` | test | Hamcrest | 3.0 | pom.xml | High |
| `TECH-SRC-021` | test | JSON Path | 2.10.0 | pom.xml | High |
| `TECH-SRC-022` | json | Jackson | 3.1.1 (tools.jackson) | pom.xml, AGENTS.md | High |
| `TECH-SRC-023` | logging | SLF4J + Logback | 2.0.17 / 1.5.32 | pom.xml | High |
| `TECH-SRC-024` | view | JSP (Jakarta Server Pages) | 3.0+ | pom.xml, AGENTS.md | High |
| `TECH-SRC-025` | coverage | JaCoCo | 0.8.14 | pom.xml | High |
| `TECH-SRC-026` | build | Maven Wrapper (./mvnw) | - | AGENTS.md | High |
| `TECH-SRC-027` | docker | Jib Maven Plugin (Docker) | 3.5.1 | pom.xml | High |

### Target (Python FastAPI)

| Technology ID | Category | Name | Version | Evidence | Confidence |
|---|---|---|---|---|---|
| `TECH-TGT-001` | language | Python | >= 3.12 | pyproject.toml, .python-version | High |
| `TECH-TGT-002` | framework | FastAPI | >= 0.136.1 | pyproject.toml | High |
| `TECH-TGT-003` | server | Uvicorn | >= 0.46.0 | pyproject.toml | High |
| `TECH-TGT-004` | orm | SQLAlchemy ORM (DEC-013) | TBD | user decision | High |
| `TECH-TGT-005` | database | SQLite (dev equivalent to H2) | TBD | user decision (Q-009) | High |
| `TECH-TGT-006` | caching | TBD (Redis / aiocache / in-memory) | TBD | open issue (ISS-005) | Medium |
| `TECH-TGT-007` | test | pytest | >= 9.0.3 | pyproject.toml | High |
| `TECH-TGT-008` | test | pytest-asyncio | >= 1.3.0 | pyproject.toml | High |
| `TECH-TGT-009` | http | httpx | >= 0.28.1 | pyproject.toml | High |
| `TECH-TGT-010` | config | pydantic-settings | >= 2.14.1 | pyproject.toml | High |
| `TECH-TGT-011` | config | python-dotenv | >= 1.2.2 | pyproject.toml | High |
| `TECH-TGT-012` | serialization | pyyaml | >= 6.0.3 | pyproject.toml | High |
| `TECH-TGT-013` | deployment | Docker | TBD | user decision (Q-008) | High |
| `TECH-TGT-014` | build | uv (or pip) | - | pyproject.toml | High |

## Detected architecture signals

| Signal ID | Signal | Evidence | Interpretation | Confidence |
|---|---|---|---|---|
| `ARCHSIG-001` | Monolithic WAR application with XML config | pom.xml (war packaging), AGENTS.md | Traditional Java monolith; no auto-configuration | High |
| `ARCHSIG-002` | Three parallel repository implementations | src/main/java/repository/{jdbc,jpa,springdatajpa} | Multiple persistence strategies; runtime profile selection | High |
| `ARCHSIG-003` | Service layer facade (ClinicServiceImpl) | src/main/java/service/ClinicServiceImpl.java | @Transactional service wrapping all repository operations | High |
| `ARCHSIG-004` | MVC controller layer | src/main/java/web/ | Spring MVC controllers with JSP view resolution | High |
| `ARCHSIG-005` | Profile-driven bean selection | AGENTS.md, business-config.xml | Three Spring profiles (jpa, jdbc, spring-data-jpa) | High |
| `ARCHSIG-006` | Caching of vets list | AGENTS.md (ClinicServiceImpl @Cacheable on findVets) | Caffeine cache for read-heavy vets query | High |
| `ARCHSIG-007` | Programmatic web initializer | PetclinicInitializer.java | Extends AbstractDispatcherServletInitializer (no web.xml) | High |
| `ARCHSIG-008` | Target: REST API (new) + JSP (existing) hybrid | user answer (Q-003) | Strangler fig pattern during transition | High |
| `ARCHSIG-009` | Existing pyproject.toml named 'gitlab-pipeline-api' | pyproject.toml | Pre-existing Python scaffold (to be renamed) | Medium |

## Build and test signals

| Area | Detected item | Command or file | Evidence | Notes |
|---|---|---|---|---|
| Build (source) | Maven build with multi-profile DB support | `pom.xml`, `./mvnw verify` | EV-TI-001, AGENTS.md | Compiles Java, runs tests, packages WAR |
| Build (target) | Python project with pyproject.toml | `pyproject.toml` | EV-TI-003 | Standard Python project definition |
| CSS build | SCSS compilation via libsass-maven-plugin | `./mvnw generate-resources -P css` | pom.xml | Only needed when changing styles |
| Test (source) | JUnit 5 + Mockito + AssertJ via Surefire | `./mvnw test`, `./mvnw verify` | EV-TI-005, AGENTS.md | Pattern: `**/*Tests.java` required |
| Test (source) | JaCoCo coverage reporting | `pom.xml` (jacoco-maven-plugin) | EV-TI-001 | XML report generated during prepare-package |
| Test (target) | pytest + pytest-asyncio | `pytest` | EV-TI-003 | Configured in pyproject.toml |
| CI (source) | PR: `./mvnw -B verify` on Java 17 + 21; main: + SonarCloud | `.github/` | AGENTS.md | GitHub Actions |
| Docker (source) | Jib Maven Plugin for containerization | `pom.xml` | EV-TI-001 | Base image: jetty:11.0-jdk17 |
| Suppressed scanning | org.springframework:* excluded from spring-data-jpa | `pom.xml` | EV-TI-001 | Avoids version conflicts |

## Missing information

| Missing ID | Description | Needed by phase | Blocking | Resolution path |
|---|---|---|---|---|
| `MISS-001` | Actual test results and coverage metrics for Java source | Phase 2 | NO | Run `./mvnw verify` and capture output |
| `MISS-002` | Python caching library (Redis/aiocache/in-memory) selection | Phase 2 | NO | Evaluate options in Phase 2 |
| `MISS-003` | Python project source directory structure (petclinic_api/) | Phase 2 | NO | Define and create during implementation |
| `MISS-004` | H2 database init scripts location and content | Phase 2 | NO | Find in src/main/resources and analyze |
| `MISS-005` | SQLAlchemy model definitions for petclinic domain | Phase 3 | NO | Derive from JPA entities in Phase 2 |

## Questions enabled by this inventory

| Question ID | Question | Reason |
|---|---|---|
| Q-005 | How will hybrid architecture connect JSP and Python? | Both services need to coexist; deployment topology not decided |
| Q-018 | What are the rollback expectations? | Two independent backends require clear rollback strategy |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| target-context | tech-inventory | input | Tech inventory derives roots from target context |
| pom.xml | TECH-SRC-* | evidence | All source technologies from Maven POM |
| pyproject.toml | TECH-TGT-* | evidence | Target technologies from Python project config |
| user answers | TECH-TGT-004, TECH-TGT-005, TECH-TGT-013 | decision | ORM, DB, deployment decisions |
| AGENTS.md | ARCHSIG-* | evidence | Architecture patterns documented |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — complete technical inventory for source and target |
