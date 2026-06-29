# Project Context: spring-framework-petclinic (Archivist Agent)

## Project Identification

| Property | Value |
|---|---|
| **Project name** | spring-framework-petclinic |
| **Version control platform** | GitHub |
| **Repository** | `spring-framework-petclinic` |
| **Framework** | Spring Framework 7.0.x (Plain XML config, NOT Spring Boot) |

## Openspec Directory Structure

| Path | Purpose |
|---|---|
| `openspec/changes/` | Active changes directory — contains all in-progress changes |
| `openspec/changes/archive/` | Archive destination for completed/closed changes |
| `openspec/specs/` | Main specifications directory (may not exist until first spec is created) |
| `openspec/changes/<name>/specs/` | Delta specs location within a specific change |
| `openspec/changes/<name>/tasks.md` | Task tracking file (Markdown checkboxes) |
| `openspec/schemas/` | Schema definitions (maintained in framework, not in project) |

## Schema Types Used in This Project

| Schema | Description |
|---|---|
| `init` | Context initialization — project context documents |
| `context-generator` | Agent context generation setup |
| `maintenance` | Standard change workflow (functional reqs → specs → design → tasks → validation) |
| `modernization` | Migration/modernization changes |
| `discovery` | Project discovery and analysis |

Default schema: `maintenance`

## Archive Naming & Organization

- **Pattern**: `YYYY-MM-DD-<change-name>`
- **Date format**: Local date in `YYYY-MM-DD` format (e.g., `2026-06-29-add-user-auth`)
- **Structure**: Flat directory under `openspec/changes/archive/`
- No subdirectories or nesting within archive — all archived changes are siblings

## Completion Criteria

| Aspect | Requirement |
|---|---|
| **Artifact completion** | All artifacts must have `status: "done"` in `openspec status --json` output |
| **Task completion** | All tasks must be checked (`- [x]`) in the tasks file |
| **Incomplete handling** | Warn user but allow archiving with explicit user confirmation |

## Specification Sync Rules

- **Delta spec location**: `openspec/changes/<name>/specs/<capability>/spec.md`
- **Main spec location**: `openspec/specs/<capability>/spec.md`
- A capability is a functional module or bounded context of the application
- Sync applies ADDED/MODIFIED/REMOVED/RENAMED requirement changes
- When delta specs exist, sync is automatic (no user prompt)

## Project-Specific Notes for Archiving

1. This project uses **context-generator** schema for agent context initialization changes (like this one).
2. The `AGENTS.md` file at project root contains load-bearing guidance about the project's tech stack (Spring Framework 7.0.x with XML config, JSP views, Jetty, etc.) — refer to it for project context.
3. No archived changes exist yet — `openspec/changes/archive/` is empty at project initialization.
4. No main specs (`openspec/specs/`) exist yet — this is the initial project setup.
5. The archivist agent NEVER performs git operations (staging, committing, pushing) — those are delegated to the plugin.
6. The archivist agent NEVER moves, renames, or deletes the change directory — that is the plugin's responsibility.
