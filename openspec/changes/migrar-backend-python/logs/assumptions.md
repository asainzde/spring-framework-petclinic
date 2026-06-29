# Assumptions Log

## Document control

| Field | Value |
|---|---|
| Artifact ID | `assumptions-log` |
| Artifact path | `./logs/assumptions.md` |
| Phase | `Cross-phase` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `code-analysis`, `AGENTS.md`, `user-answers` |
| Confidence | `Medium` |

## Purpose

Track assumptions made by agents when information is incomplete during Phase 1 of the Spring Petclinic to Python/FastAPI migration.

## Scope

### In scope

- Assumptions about the current application behavior
- Assumptions about the target architecture and technology
- Assumptions about business intent and scope

### Out of scope

- Validated facts
- Implementation decisions

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-ASM-001` | AGENTS.md, pom.xml | code/doc | Spring Framework Petclinic project structure | High |
| `EV-ASM-002` | pyproject.toml | code | FastAPI dependencies already present | High |
| `EV-ASM-003` | user-answers | user | User decisions and preferences | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| - | - | - | - | - |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| ISS-001 | Hybrid architecture integration approach not decided | Medium | User | Evaluate in Phase 2 | OPEN |
| ISS-002 | Rollback strategy not decided | Medium | User | Determine rollback approach | OPEN |
| ISS-003 | H2 database was selected as target but SQLite was approved as Python equivalent — this is a technical adaptation decision that should be validated | Low | Agent | Validate SQLite compatibility with petclinic data model in Phase 2 | OPEN |

## Assumptions

| Assumption ID | Phase | Assumption | Reason | Impact if wrong | Validation path | Status | Related artifacts |
|---|---|---|---|---|---|---|---|
| `ASM-001` | Phase 1 | The existing Java Petclinic has full test coverage that can serve as a baseline for parity testing | AGENTS.md shows comprehensive test suite (unit + integration) | Parity testing may be incomplete | Phase 2 VALIDATED: `./mvnw verify` executed — 84 tests pass, 82.2% line coverage | VALIDATED | modernization-setup, tech-inventory, coverage-baseline |
| `ASM-002` | Phase 1 | SQLAlchemy ORM can fully model the petclinic domain entities (Owner, Pet, Vet, Visit, PetType, Specialty) | SQLAlchemy is a mature ORM with full relationship support | Some complex mappings may require raw SQL | Phase 2 analysis: Entity model well-structured for SQLAlchemy. Phase 3: User confirmed approach. Risk documented in RSK-001/RSK-002 — mitigated by dual-run testing. | VALIDATED | tech-inventory, business-rules, risk-register |
| `ASM-003` | Phase 1 | The pyproject.toml FastAPI scaffold was a legitimate prior setup for this work | File exists in the project root under the same branch | It might be leftover from unrelated work | Confirm with user — user confirmed FastAPI is the target | VALIDATED | tech-inventory |
| `ASM-004` | Phase 1 | The three repository implementations (JPA, JDBC, Spring Data JPA) can be consolidated into a single SQLAlchemy ORM implementation | Code analysis shows the three impls share the same entity model and service layer | Loss of flexibility or behavior differences | Phase 2 analysis complete: FND-003 documents all differences. Phase 3: User confirmed Strangler Fig approach; repository consolidation part of MC-003 accepted candidate. | VALIDATED | modernization-setup, findings, modernization-candidates |
| `ASM-005` | Phase 1 | Docker containerization is sufficient for deployment (no additional orchestration requirements) | User chose containerized (Docker) deployment | Production may require K8s/ECS orchestration | Phase 3: No further constraints identified. User confirmed no specific constraints (DEC-016). Docker confirmed as target. | VALIDATED | modernization-setup |
| `ASM-006` | Phase 1 | The project name change from 'gitlab-pipeline-api' to 'petclinic-api' does not affect any external integrations | No evidence of GitLab CI or external systems referencing the project name | Deployment scripts or CI may break | Phase 2: No external references found in codebase. Low risk. Phase 3: User confirmed rename. | VALIDATED | modernization-setup, risk-register |
| `ASM-007` | Phase 1 | User decisions captured in Phase 1 correctly represent the business stakeholders' intent | Asked directly to the user who initiated the change | Re-work if stakeholder intent differs | Phase 3: All Phase 1 decisions reconfirmed. 8 new Phase 3 decisions added. User explicitly confirmed Phase 3 closure. | VALIDATED | decisions-log, questionnaire |
| `ASM-008` | Phase 1 | The existing JSP views will continue to function unchanged on the Java backend during the hybrid phase | User chose hybrid/monolith-first approach | JSP may need modifications if routing changes | Phase 2: Confirmed that JSP views (9 files) continue on Java. Phase 3: Hybrid integration resolved — side-by-side deployment (separate URLs). JSP unchanged. | VALIDATED | modernization-setup, impacted-components |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| ASM-001 | tech-inventory | informs | Test baseline assumption |
| ASM-002 | tech-inventory | informs | ORM capability assumption |
| ASM-004 | modernization-setup | informs | Backend consolidation assumption |
| ASM-005 | modernization-setup | informs | Deployment assumption |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — all Phase 1 assumptions captured |
| `0.2` | `2026-06-11` | `code-analyzer` | Phase 2 update — ASM-001 validated (84 tests pass); ASM-002/ASM-004/ASM-006/ASM-008 updated with Phase 2 findings |
| `0.3` | `2026-06-11` | `decision-facilitator` | Phase 3 update — ASM-002 through ASM-008 validated; ISS-001 and ISS-002 resolved; all assumptions confirmed |
