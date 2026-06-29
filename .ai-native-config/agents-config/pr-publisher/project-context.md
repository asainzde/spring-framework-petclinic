# PR Publisher — Project Context

## Platform Details

GitHub version control platform using the `gh` (GitHub CLI) tool for pull request management.

## Platform Commands

**pr_check_command**
```bash
gh pr list --head "{head}" --state open --json url --jq '.[].url'
```

**pr_create_command**
```bash
gh pr create \
  --base "{base}" \
  --head "{head}" \
  --title "{title}" \
  --body "{body}"
```

**base_branch**: `main`

## Additional Context

- **Platform**: GitHub
- **Repository**: `spring-petclinic/spring-framework-petclinic`
- **CLI tool**: `gh` (GitHub CLI)
- **Authentication**: Token-based (via `gh auth` or `GITHUB_TOKEN` environment variable)
