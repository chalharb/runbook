# Runbook Repository: Agent Instructions

This file is the single source of instructions for all AI agents (Claude, Copilot, GPT/Codex, Cursor, Gemini and others).
`CLAUDE.md` points to this file. VS Code Copilot reads it directly.

## Layout

```
projects/<project>/
  README.md            # project overview, services, contacts
  incidents/<slug>.md  # incident resolution runbooks
  incidents/assets/<slug>/01-<what-it-shows>.png  # images for that runbook
  deployments/<slug>.md
  rollbacks/<slug>.md
  setup/<slug>.md
templates/             # the only allowed runbook formats
.agents/skills/        # skills (SKILL.md, Agent Skills format)
.agents/agents/        # agent definitions
```

- `<project>` and `<slug>` are lowercase kebab-case. Example: `projects/payments-api/incidents/db-connection-pool-exhausted.md`.
- Each runbook starts with the YAML front matter of its template. Search depends on these fields.

## Images

Screenshots, diagrams and recordings follow one pattern. The `.githooks/pre-commit` hook rejects images that do not follow it.

- Path: `projects/<project>/<type>/assets/<runbook-slug>/<NN>-<what-it-shows>.<ext>`.
  Example: `projects/payments-api/incidents/assets/db-connection-pool-exhausted/02-grafana-pool-usage.png`.
- `<runbook-slug>` is the runbook file name without `.md`. Each runbook has its own folder. Do not share images between runbooks.
- `<NN>` is 2 digits: the order of the image in the runbook (`01`, `02`, ...). `<what-it-shows>` is lowercase kebab-case.
- Formats: `.png` for screenshots, `.svg` for diagrams, `.gif` for short screen recordings, `.jpg` for photos only.
- Size: 500 KB at most for each file. Crop to the part that matters. Width 1600 px at most.
- Link with a relative path and alt text that says what the image shows:
  `![Grafana pool usage at 100% during the incident](assets/db-connection-pool-exhausted/02-grafana-pool-usage.png)`
- Put the image directly after the step it belongs to. The text must make sense without the image. Write the important values in the text too.
- Before you add a screenshot, remove or blur secrets, tokens, customer data, internal IP addresses and personal names.
- When you rename a runbook, rename its `assets/<runbook-slug>/` folder and update the links. When you delete a runbook, delete its folder.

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
