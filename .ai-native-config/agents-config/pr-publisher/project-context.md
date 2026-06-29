# pr-publisher — Project Context

## Platform

GitLab (using `glab` CLI)

## Commands

**`pr_create_command`**
```bash
glab mr create \
  --source-branch "{head}" \
  --target-branch "{base}" \
  --title "{title}" \
  --description "{body}" \
  --yes
```

**`pr_check_command`**
```bash
glab mr list \
  --source-branch "{head}" \
  --output json
```

## Configuration

**`base_branch`**: `main`
