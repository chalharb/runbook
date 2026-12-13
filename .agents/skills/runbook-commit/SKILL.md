---
name: runbook-commit
description: Commit runbook and repository changes with a Conventional Commits message. Use after a runbook is created or updated, or when the user asks to commit.
---

# Runbook Commit

Make commits that follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/).

## Format

```
<type>(<scope>): <description>

[body]

[footer]
```

- `description`: imperative, lowercase start, no period at the end, 72 characters or fewer for the full first line.
- `scope`: the project folder name for runbook changes. Use `templates`, `skills`, `agents` or `repo` for other changes.

## Choose the type

| Change | Type | Example |
|--------|------|---------|
| New runbook | `docs` | `docs(payments-api): add incident runbook for db pool exhaustion` |
| Update runbook content | `docs` | `docs(payments-api): update rollback steps for v2 migrations` |
| Fix a typo or a wrong command | `fix` | `fix(payments-api): correct kubectl namespace in deploy runbook` |
| New project | `docs` | `docs(checkout-web): add project overview` |
| Delete a runbook | `docs` | `docs(payments-api): remove obsolete redis setup runbook` |
| Template change | `feat` or `fix` | `feat(templates): add data considerations to rollback` |
| Skill or agent change | `feat` or `fix` | `fix(skills): rank symptom matches first in search` |
| Hooks, scripts, config | `chore` / `ci` | `chore(repo): add commit-msg hook` |

A change that breaks the template format of existing runbooks: add `!` after the scope, and a `BREAKING CHANGE:` footer.

## Steps

1. Run `git status` and `git diff`. See what changed.
2. Make one commit for each logical change. Do not mix projects in one commit. If one change touches 2 projects, use scope `repo`.
3. Stage only the files of that change: `git add <paths>`. Do not use `git add -A`.
4. Commit a runbook and its `assets/<runbook-slug>/` images together, in the same commit.
5. In the body, list the runbook paths and say why the change was made (for example, the incident ticket).
6. Show the message to the user. Commit only after they approve.
7. Commit with your tool's normal attribution footer, if it has one.
8. Do not push unless the user asks.

The `.githooks/commit-msg` hook rejects a bad first line. The `.githooks/pre-commit` hook rejects images with a bad path, name or size. If a hook rejects your commit, fix the cause. Do not use `--no-verify`.
