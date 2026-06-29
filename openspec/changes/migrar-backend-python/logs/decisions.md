# Decisions Log

## Document control

| Field | Value |
|---|---|
| Artifact ID | `decisions-log` |
| Artifact path | `./logs/decisions.md` |
| Phase | `Cross-phase` |
| Status | `DRAFT` |
| Version | `0.1` |
| Last updated | `2026-06-11` |
| Owner agent | `modernization-orchestrator` |
| Source inputs | `user-answers` |
| Confidence | `High` |

## Purpose

Track decisions made by the user or accepted from evidence during Phase 1 (Intake) of the Spring Petclinic to Python/FastAPI migration.

## Scope

### In scope

- Explicit decisions made by the user during Phase 1
- Decisions about business objective, target architecture, technology choices, and migration approach

### Out of scope

- Implementation-level decisions (Phase 2/3/4)
- Technical design decisions not yet made

## Inputs and evidence

| Evidence ID | Source | Type | Relevant detail | Confidence |
|---|---|---|---|---|
| `EV-DEC-001` | Q-001 answer | user | Business objective: Modernize tech stack | High |
| `EV-DEC-002` | Q-002 answer | user | Target framework: FastAPI | High |
| `EV-DEC-003` | Q-003 answer | user | Architecture: Hybrid/monolith-first | High |
| `EV-DEC-004` | Q-004 answer | user | Persistence scope: All three backends | High |
| `EV-DEC-005` | Q-006 answer | user | Database: H2 (in-memory) | High |
| `EV-DEC-006` | Q-007 answer | user | Functional parity: Full parity | High |
| `EV-DEC-007` | Q-008 answer | user | Deployment: Containerized (Docker) | High |
| `EV-DEC-008` | Q-009 answer | user | Dev DB equivalent: SQLite via SQLAlchemy | High |
| `EV-DEC-009` | Q-010 answer | user | Timeline: No fixed timeline | High |
| `EV-DEC-010` | Q-011 answer | user | Team: Same team owns both | High |
| `EV-DEC-011` | Q-012 answer | user | Project name: Rename to petclinic-api | High |
| `EV-DEC-012` | Q-013 answer | user | Testing: Full parity testing (dual-run) | High |
| `EV-DEC-013` | Q-014 answer | user | ORM: SQLAlchemy ORM | High |
| `EV-DEC-014` | Q-015 answer | user | API design: Standard RESTful JSON | High |
| `EV-DEC-015` | Q-016 answer | user | Caching: Yes, implement caching | High |
| `EV-DEC-016` | Q-017 answer | user | Constraints: No specific constraints | High |
| `EV-DEC-017` | Q-019 answer | user | Architectural patterns: Use Python-native patterns | High |

## Assumptions

| Assumption ID | Description | Impact | Validation needed | Status |
|---|---|---|---|---|
| ASM-001 | Decisions captured reflect current business intent | Misalignment if intent changes | Re-validate at Phase 3 | ACCEPTED |

## Open issues

| Issue ID | Description | Severity | Owner | Required action | Status |
|---|---|---|---|---|---|
| ISS-001 | Hybrid architecture integration approach not decided | Medium | User | Evaluate in Phase 2 | OPEN |

## Decisions

| Decision ID | Phase | Decision | Category | Rationale | Made by | Date | Status | Supersedes | Related artifacts |
|---|---|---|---|---|---|---|---|---|---|
| `DEC-001` | Phase 1 | Migrate Spring Petclinic Java backend to Python/FastAPI | Business objective | Modernize tech stack, leverage Python ecosystem | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-002` | Phase 1 | Use FastAPI as the target web framework | Technology | Already scaffolded in pyproject.toml, modern Python web framework | User | 2026-06-11 | ACTIVE | NA | questionnaire, tech-inventory, modernization-setup |
| `DEC-003` | Phase 1 | Hybrid architecture: REST API first + maintain existing JSP | Architecture | Iterative migration, keep existing frontend operational | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-004` | Phase 1 | Migrate all three persistence backends (JPA, JDBC, Spring Data JPA) | Scope | Full functional parity required | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-005` | Phase 1 | Use H2 in-memory database for development | Database | Consistent with current dev setup | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-006` | Phase 1 | Full functional parity (owners, pets, vets, visits, specialties) | Scope | All existing features must be migrated | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-007` | Phase 1 | Containerized deployment (Docker) | Deployment | Modern deployment standard | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-008` | Phase 1 | Use SQLite via SQLAlchemy as H2 equivalent for Python dev | Database | H2 is Java-native, SQLite is the natural Python equivalent | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-009` | Phase 1 | No fixed timeline; relaxed schedule | Timeline | Open-ended, quality-focused delivery | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-010` | Phase 1 | Same team maintains both Java and Python during transition | Team | No team handoff required | User | 2026-06-11 | ACTIVE | NA | questionnaire |
| `DEC-011` | Phase 1 | Rename project from gitlab-pipeline-api to petclinic-api | Project setup | Correct name reflecting actual project | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-012` | Phase 1 | Full parity testing: dual-run tests against Java and Python | Testing | Validate behavioral equivalence | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-013` | Phase 1 | Use SQLAlchemy ORM for data access | Technology | Python-native ORM approach | User | 2026-06-11 | ACTIVE | NA | questionnaire, tech-inventory |
| `DEC-014` | Phase 1 | Standard RESTful JSON API design (GET/POST/PUT/DELETE) | API design | Clean, idiomatic REST APIs | User | 2026-06-11 | ACTIVE | NA | questionnaire |
| `DEC-015` | Phase 1 | Implement caching in Python backend | Technology | Equivalent to Caffeine @Cacheable for vets | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-016` | Phase 1 | No specific business/technical constraints | Constraints | Proceed with standard best practices | User | 2026-06-11 | ACTIVE | NA | modernization-setup |
| `DEC-017` | Phase 1 | Use Python-native patterns (not replicate Spring idioms) | Architecture | Accept natural framework differences | User | 2026-06-11 | ACTIVE | NA | questionnaire, modernization-setup |
| `DEC-018` | Phase 2 | Proceed with strangler fig pattern (API-first) incremental migration | Architecture | Recommended by feasibility report (High technical feasibility) and aligned with DEC-003 hybrid approach | Agent | 2026-06-11 | PROPOSED | NA | feasibility-report, modernization-candidates |
| `DEC-019` | Phase 2 | Use cachetools.TTLCache for Python caching (lightweight equivalent to Caffeine) | Technology | Lightweight in-memory caching; no external dependency (Redis) needed for petclinic scale | Agent | 2026-06-11 | PROPOSED | NA | modernization-candidates |
| `DEC-020` | Phase 2 | Store pet photos as Base64 in JSON (simpler than multipart for initial parity) | Technology | Simplifies API contract; overhead acceptable for demo app scale | User | 2026-06-11 | CONFIRMED | NA | modernization-candidates |
| `DEC-021` | Phase 3 | Hybrid integration: Side-by-side with separate URLs | Architecture | Simplest approach, no frontend changes required | User | 2026-06-11 | ACTIVE | NA | analysis-validation, decision-summary |
| `DEC-022` | Phase 3 | Rollback: Dual-run (both backends available) | Execution | Safest approach for strangler fig; Java stays running | User | 2026-06-11 | ACTIVE | NA | analysis-validation, decision-summary |
| `DEC-023` | Phase 3 | Pet name uniqueness: Enforce (case-insensitive) | Business rule | Add unique constraint on (owner_id, name) in SQLAlchemy | User | 2026-06-11 | ACTIVE | NA | business-rules-validation, decision-summary |
| `DEC-024` | Phase 3 | Telephone uniqueness: Allow duplicates | Business rule | No business requirement for unique telephones | User | 2026-06-11 | ACTIVE | NA | business-rules-validation, decision-summary |
| `DEC-025` | Phase 3 | XML endpoint for vets: Drop — JSON only | Scope | REST API returns JSON only | User | 2026-06-11 | ACTIVE | NA | decision-summary, api-contract |
| `DEC-026` | Phase 3 | Monitoring/AOP parity: Not needed | Observability | CallMonitoringAspect equivalent not required | User | 2026-06-11 | ACTIVE | NA | decision-summary, architecture-impact |
| `DEC-027` | Phase 3 | Photo max size: Keep 1 MB | Business rule | Maintain parity with original Java limit | User | 2026-06-11 | ACTIVE | NA | business-rules-validation, decision-summary |
| `DEC-028` | Phase 3 | Accept 30 functional scenarios as parity test baseline | Testing | User accepted all 30 FTB scenarios | User | 2026-06-11 | ACTIVE | NA | decision-summary, functional-parity-tests |

## Traceability

| Source item | Target item | Relationship | Notes |
|---|---|---|---|
| DEC-001 to DEC-017 | questionnaire, modernization-setup, tech-inventory | input | User decisions inform all discovery artifacts |
| DEC-003 | ISS-001 | opens | Hybrid architecture needs detailed resolution |

## Changelog

| Version | Date | Author/Agent | Change summary |
|---|---|---|---|
| `0.1` | `2026-06-11` | `modernization-orchestrator` | Initial draft — all Phase 1 decisions captured |
| `0.2` | `2026-06-11` | `code-analyzer` | Phase 2 update — 3 new proposed decisions added (strangler fig, caching, photo storage) |
| `0.3` | `2026-06-11` | `decision-facilitator` | Phase 3 update — DEC-003, DEC-015 superseded; DEC-018/019/020 confirmed; 8 new Phase 3 decisions added (DEC-021 to DEC-028) |
