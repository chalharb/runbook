# Runbook Repository: Agent Instructions

This file is the single source of instructions for all AI agents (Claude, Copilot, GPT/Codex, Cursor, Gemini and others).
`CLAUDE.md` points to this file. VS Code Copilot reads it directly.

## Layout

```
projects/<project>/
  README.md            # project overview, services, contacts
  incidents/<slug>.md  # incident resolution runbooks
  deployments/<slug>.md
  rollbacks/<slug>.md
  setup/<slug>.md
templates/             # the only allowed runbook formats
.agents/skills/        # skills (SKILL.md, Agent Skills format)
.agents/agents/        # agent definitions
```

- `<project>` and `<slug>` are lowercase kebab-case. Example: `projects/payments-api/incidents/db-connection-pool-exhausted.md`.
- Each runbook starts with the YAML front matter of its template. Search depends on these fields.

## Skills

Use the skill that matches the task. Each skill is a plain Markdown file. If your tool does not load skills, read the file and follow it.

| Task | Skill |
|------|-------|
| Find a runbook or a known issue | `.agents/skills/runbook-search/SKILL.md` |
| Create or update a runbook from known facts | `.agents/skills/runbook-author/SKILL.md` |
| Build a runbook by interview, one question at a time | `.agents/skills/runbook-builder/SKILL.md` |
| Commit runbook changes | `.agents/skills/runbook-commit/SKILL.md` |

## Rules

1. Always start from a file in `templates/`. Do not add, remove or rename the `##` sections.
2. Do not invent commands, hostnames, dashboards or contacts. Write `TODO:` and the question when a fact is missing.
3. Never write secrets, passwords, tokens or customer data in a runbook. Refer to the secret store by name.
4. Use Conventional Commits for every commit. See the `runbook-commit` skill.
5. Commands must work on macOS, Linux and Windows. Prefer your file tools. In a shell, use `git` commands (for example `git grep`), not `grep`, `find`, `sed` or PowerShell-only commands. Use `/` in paths.
6. Do not push. Do not commit without the user's approval of the message.
