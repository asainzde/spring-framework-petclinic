# Target Context

## Document control

| Field | Value |
|---|---|
| Artifact ID | `target-context` |
| Artifact path | `./discovery/target-context.md` |
| Phase | `Phase 1 - Intake` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `questionnaire`, `assumptions-log`, `open-issues-log`, `code-analysis`, `AGENTS.md` |
| Confidence | `High` |

## Purpose

Define the application target to prevent analyzing the workflow repository by mistake. This describes both the source (Java Spring Petclinic) and the target (Python FastAPI petclinic-api).

## Scope

### In scope

- Source project root: the existing Java Spring Petclinic
- Target project root: the new Python FastAPI backend (within the same repo)
- Source and test roots for both source and target
- Build and execution context

### Out of scope

- Internal dependency analysis (Phase 2)
- Deep code structure analysis (Phase 2)

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-TC-001` | AGENTS.md | doc | Project architecture, commands, config | High |
| `EV-TC-002` | pom.xml | code | Maven build, Java 17, Spring Framework 7.x | High |
| `EV-TC-003` | pyproject.toml | code | Python/FastAPI project scaffold | High |
| `EV-TC-004` | Q-002, Q-003, Q-012 | user | FastAPI target, hybrid architecture, rename to petclinic-api | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| ASM-003 | pyproject.toml FastAPI scaffold is the legitimate target setup | Low-medium | Confirmed by user | VALIDATED |
| ASM-006 | Rename from gitlab-pipeline-api to petclinic-api doesn't break external integrations | Low | Check for references in Phase 2 | OPEN |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| ISS-001 | Hybrid architecture integration approach undecided | Medium | User | Evaluate in Phase 2 | OPEN |
| ISS-003 | H2 to SQLite equivalence needs validation | Low | Agent | Phase 2 analysis | OPEN |

## Roots

| Field | Value | Required | Confidence | Evidence |
|---|---|---|---:|---|---|
| `workflow_root` | `/home/lzlqr3/projects/modernization/nuevoframework/spring-framework-petclinic-aegeamon` | Yes | High | EV-TC-001 |
| `target_project_root` | `/home/lzlqr3/projects/modernization/nuevoframework/spring-framework-petclinic-aegeamon` | Yes | High | EV-TC-003, EV-TC-004 |
| `source_roots` | `src/main/java/org/springframework/samples/petclinic/` (Java source) | Yes | High | EV-TC-001, EV-TC-002 |
| `test_roots` | `src/test/java/org/springframework/samples/petclinic/` (Java tests) | Yes | High | EV-TC-001 |
| `resource_roots` | `src/main/resources/spring/`, `src/main/webapp/` | No | High | EV-TC-001 |

## Build and execution context

| Field | Value | Required | Confidence | Evidence |
|---|---|---|---:|---|---|
| `build_files` | `pom.xml` (source), `pyproject.toml` (target) | Yes | High | EV-TC-002, EV-TC-003 |
| `run_commands` | `./mvnw jetty:run-war` (source Java), `uvicorn petclinic_api.main:app` (target Python) | Yes | High | EV-TC-001 |
| `test_commands` | `./mvnw test` (source Java), `pytest` (target Python) | Yes | High | EV-TC-001, pyproject.toml |
| `runtime_requirements` | Java 17+ / Jetty (source), Python >=3.12 / Uvicorn (target) | No | High | EV-TC-002, EV-TC-003 |

## Target validation

| Check | Result | Evidence | Notes |
|---|---|---|---|
| Target is not the workflow repository | FAIL | EV-TC-003, EV-TC-004 | The Python target is being built within the same repository (monorepo approach). The target project root == workflow root. This is an accepted architecture: the Python backend coexists with the Java source in the same repo during the hybrid migration phase. |
| Source roots contain application code | PASS | EV-TC-001, EV-TC-002 | `src/main/java/org/springframework/samples/petclinic/` contains all Java application code |
| Test roots detected | PASS | EV-TC-001 | `src/test/java/org/springframework/samples/petclinic/` contains test code |
| Build file detected | PASS | EV-TC-002, EV-TC-003 | `pom.xml` for source, `pyproject.toml` for target |

## Ambiguities

| Ambiguity ID | Description | Impact | Required resolution |
|---|---|---|---|
| `AMB-001` | Target project root is in the same repo as the workflow root. This is acceptable for a monorepo/hybrid approach but the analyzer must distinguish Java source from Python target code. | Medium | In Phase 2, explicitly separate Java source roots from Python target roots |
| `AMB-002` | The pyproject.toml project name is currently 'gitlab-pipeline-api' but should be renamed to 'petclinic-api' per user decision. Source code layout for the Python project is not yet defined. | Low | Create Python source tree (e.g., `petclinic_api/`) and update pyproject.toml |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| questionnaire | target-context | input | User decisions define target context |
| AGENTS.md | target-context | input | Project architecture guidance |
| pom.xml, pyproject.toml | target-context | input | Build and project files |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — source and target context defined |
