# Archivist Context — spring-framework-petclinic

> **Project**: Spring PetClinic (Spring Framework 7.0.x, XML-configured, JSP views)
> **Version control**: GitHub
> **Main branch**: `main`

---

## 1. Directory Structure & Paths

| Path | Description |
|------|-------------|
| `openspec/changes/` | Active changes directory |
| `openspec/changes/archive/` | Archive destination path (flat directory, `YYYY-MM-DD-<name>` pattern) |
| `openspec/schemas/` | Symlink to `{env:AINATIVE_FRAMEWORK_DIR}/openspec/schemas/` — schema definitions |
| `openspec/changes/<name>/specs/` | Delta specs location within a change |
| `openspec/specs/` | Main specs directory (not yet created for this project — no specs exist yet) |

> **Note**: No `openspec/specs/` directory currently exists in this project. This is expected during initial AINative context setup. When delta specs are synced, they will write here.

---

## 2. Available Schemas

The following schemas are registered at `openspec/schemas/` (symlinked from the framework):

| Schema | Path | Used by |
|--------|------|---------|
| `context-generator` | `openspec/schemas/context-generator/schema.yaml` | `context-init-ainative` change |
| `maintenance` | `openspec/schemas/maintenance/schema.yaml` | General project evolution |
| `modernization` | `openspec/schemas/modernization/schema.yaml` | `migrar-backend-python` change |
| `discovery` | `openspec/schemas/discovery/` | Initial discovery workflows |
| `init` | `openspec/schemas/init/` | Framework initialization |

### Active Changes

| Change | Schema | Created | Has Specs? |
|--------|--------|---------|------------|
| `context-init-ainative` | `context-generator` | 2026-06-29 | No |
| `migrar-backend-python` | `cbn-modernization-driven` | — | No |

---

## 3. Spec Sync Rules

| Aspect | Description |
|--------|-------------|
| **Delta spec location** | `openspec/changes/<name>/specs/<capability>/spec.md` |
| **Main spec location** | `openspec/schemas/<schema>/specs/` |
| **Capability definition** | A functional module or bounded context of the application |
| **Sync behavior** | Delta specs are compared with the main schema templates |
| **Current state** | No specs exist yet — this project has not synced any specs. The first specs will be created when changes with specs content are archived. |

---

## 4. Artifact Completion Criteria

| Aspect | Description |
|--------|-------------|
| **Valid artifact statuses** | `proposal`, `specs`, `design`, `tasks`, `test-plan`, `validation-results`, `done` |
| **Completion check** | All artifacts must have `status: "done"` in `openspec status --json` output |
| **Incomplete handling** | Display warning with list of incomplete artifacts; prompt user for confirmation; proceed if user agrees |

### Schema-Specific Artifacts

#### context-generator schema
| Artifact ID | Generates | Description |
|-------------|-----------|-------------|
| `setup-process` | `setup-report.md` | Report about the configuration of the process |
| `finish-report` | `finish-report.md` | Final report of the process |

#### maintenance schema
Refer to `openspec/schemas/maintenance/schema.yaml` for full artifact list.

---

## 5. Task Tracking

| Aspect | Description |
|--------|-------------|
| **Syntax** | Markdown checkboxes: `- [ ]` (incomplete), `- [x]` (complete) |
| **Tasks file** | Located at path from `openspec status --json` output |
| **Incomplete handling** | Display warning with count of incomplete tasks; prompt user for confirmation; proceed if user agrees |
| **No tasks file** | Proceed without warning |

---

## 6. Archive Naming & Organization

| Aspect | Convention |
|--------|------------|
| **Naming pattern** | `YYYY-MM-DD-<name>` |
| **Date format** | Local date in `YYYY-MM-DD` format |
| **Archive structure** | Flat directory under `openspec/changes/archive/` |
| **Archive location** | `openspec/changes/archive/YYYY-MM-DD-<name>/` |
| **No project-specific overrides** | Default convention applies |

---

## 7. CLI Tool & Commands

| Command | Purpose |
|---------|---------|
| `openspec list --json` | List all active changes |
| `openspec status --change "<name>" --json` | Check change status (artifacts, schema, tasks) |

> The `openspec` CLI tool manages the full change lifecycle. All git operations (staging, committing, moving) are delegated to the orchestrator plugin — the archivist agent never runs git commands.

---

## 8. Guardrails for This Agent

- **No git operations** — all git operations (staging, committing, moving) are delegated to the plugin
- **No directory moves** — moving the change directory to archive is handled exclusively by the plugin
- **Inform and confirm** — do not block on warnings; inform the user, ask for confirmation, then proceed
- **Spec sync via Task** — use the Task tool to invoke `openspec-sync-specs`; do not attempt spec sync manually
- **Always show combined summary** before syncing delta specs, if they exist
- **Version control platform**: GitHub — PRs, issues, and all GitHub features are available
