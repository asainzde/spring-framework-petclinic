# pr-publisher — Project Context

## Platform Details

GitHub version control platform using the `gh` (GitHub CLI) tool.

## Platform Commands

**`pr_check_command`**
```bash
gh pr list --head "{head}" --state open --json url --jq '.[].url'
```

**`pr_create_command`**
```bash
gh pr create \
  --base "{base}" \
  --head "{head}" \
  --title "{title}" \
  --body "{body}"
```

## Configuration

**`base_branch`**: `main`

## Additional Context

- **Platform**: GitHub
- **Repository**: `spring-petclinic/spring-framework-petclinic`
- **CLI tool**: `gh` (GitHub CLI)
- **Project branch**: `openspec/changes/context-init-ainative`
