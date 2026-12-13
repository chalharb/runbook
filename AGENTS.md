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
INDEX.md               # generated: one row for each runbook, with synonyms. Do not edit.
.agents/skills/        # skills (SKILL.md, Agent Skills format)
.agents/agents/        # agent definitions
```

- `<project>` and `<slug>` are lowercase kebab-case. Example: `projects/payments-api/incidents/db-connection-pool-exhausted.md`.
- Runbooks have no YAML front matter. The metadata is a block of badges under the `#` title. Search depends on these badges.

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

## Badges

The badges under the `#` title are the runbook metadata. They use [shields.io](https://shields.io) static badges. There is no front matter.

Badge format: `![<Alt Label>: <value>](https://img.shields.io/badge/<url-label>-<url-value>-<color>)`

- The alt text holds the exact value. Search uses the alt text.
- In the URL, write each `-` as `--` and each space as `%20`. Example: `platform-team` becomes `platform--team`.
- Values are lowercase kebab-case. Dates are `YYYY-MM-DD`.

| Alt label | URL label | Value | Color | How many |
|-----------|-----------|-------|-------|----------|
| `Owner` | `owner` | team name | `57606a` | 1 |
| `Last Updated` | `last%20updated` | date of the newest Changelog entry | `informational` | 1 |
| `type` | `type` | `incident` | `8b0000` | 1 |
| `type` | `type` | `deployment` | `blue` | |
| `type` | `type` | `rollback` | `purple` | |
| `type` | `type` | `setup` | `green` | |
| `severity` | `severity` | `sev1` | `red` | 1, incidents only |
| `severity` | `severity` | `sev2` | `orange` | |
| `severity` | `severity` | `sev3` | `yellow` | |
| `severity` | `severity` | `sev4` | `lightgrey` | |
| `service` | `service` | service name | `0e7490` | 1 or more |
| `environment` | `environment` | environment name | `yellowgreen` | 1 or more, deployments and rollbacks only |
| `tag` | `tag` | free keyword | `lightgrey` | 0 or more |

Layout: one paragraph for each group, with a blank line between the groups. The reference is `projects/example-api/incidents/db-connection-pool-exhausted.md`.

```markdown
![Owner: platform-team](https://img.shields.io/badge/owner-platform--team-57606a)
![Last Updated: 2026-12-13](https://img.shields.io/badge/last%20updated-2026--12--13-informational)

![type: incident](https://img.shields.io/badge/type-incident-8b0000) ![severity: sev2](https://img.shields.io/badge/severity-sev2-orange)

![service: api](https://img.shields.io/badge/service-api-0e7490) ![service: postgres](https://img.shields.io/badge/service-postgres-0e7490)

![tag: database](https://img.shields.io/badge/tag-database-lightgrey)
```

- Groups in order: owner and last updated; type and severity; services; environments (deployments and rollbacks); tags.
- Use only the labels and colors in this table.
- `type` must match the folder. The project is the folder name, so there is no project badge.
- Badge text goes to shields.io. Do not put hostnames, IP addresses, customer names or secrets in a badge.

## Changelog

Each runbook ends with a `## Changelog` section. Newest entry first, one line for each change:

```markdown
## Changelog
- 2026-12-12: Updated idle transactions query
- 2026-08-15: Created DB connection runbook
```

When you create or change a runbook, add an entry with today's date. Set the `Last Updated` badge to the same date. A change to the synonyms only needs no entry.

## Synonyms

Each runbook has one hidden comment line after the badges, before the first `##` section. GitHub does not show it. `INDEX.md` shows it, and search uses it.

```markdown
<!-- synonyms: db, postgresql, too many connections, api slow, 503 errors -->
```

- The agent generates the synonyms. The user can change them.
- Give the words a reader can search for but that are not in the title or badges:
  - short forms and full forms: `db` / `database`, `k8s` / `kubernetes`, `cert` / `certificate`
  - other product names: `postgres` / `postgresql`, `rabbit` / `amqp`
  - plain words a user or a support agent uses: `site down`, `users logged out`, `payment failed`
  - related error codes and messages that are not in `## Symptoms`: `503`, `ECONNRESET`
  - other words for the task: `release` / `ship` / `deploy`, `revert` / `undo`
- 5 to 15 entries, lowercase, separated by `, `. One line. Do not use `-->` inside the line.
- No hostnames, IP addresses, customer names or secrets.


## Skills

Use the skill that matches the task. Each skill is a plain Markdown file. If your tool does not load skills, read the file and follow it.

| Task | Skill |
|------|-------|
| Find a runbook or a known issue | `.agents/skills/runbook-search/SKILL.md` |
| Create or update a runbook from known facts | `.agents/skills/runbook-author/SKILL.md` |
| Build a runbook by interview, one question at a time | `.agents/skills/runbook-builder/SKILL.md` |
| Fill in badges, synonyms and missing sections of a hand-written runbook | `.agents/skills/runbook-enrich/SKILL.md` |
| Commit runbook changes | `.agents/skills/runbook-commit/SKILL.md` |

## Index

`INDEX.md` lists every runbook with its badges, synonyms and tickets, in one table for each project under a `## <project>` heading. `scripts/build-index.sh` builds it from the badges. The pre-commit hook rebuilds it and stages it in each commit that changes a runbook. Do not edit `INDEX.md` by hand. To rebuild it without a commit, run `git runbook-index`. It works in PowerShell, cmd and bash.

## Rules

1. Always start from a file in `templates/`. Do not add, remove or rename the `##` sections.
2. Do not invent commands, hostnames, dashboards or contacts. Write `TODO:` and the question when a fact is missing.
3. Never leave a `## Related` or `## Related INC/RITMs` section empty. If there is nothing to link, write `- N/A`. Use `- N/A` when nothing exists, and `TODO:` when something exists but is not known yet.
4. Never write secrets, passwords, tokens or customer data in a runbook. Refer to the secret store by name.
5. Use Conventional Commits for every commit. See the `runbook-commit` skill.
6. Commands must work on macOS, Linux and Windows. Prefer your file tools. In a shell, use `git` commands (for example `git grep`), not `grep`, `find`, `sed` or PowerShell-only commands. Use `/` in paths.
7. Do not push. Do not commit without the user's approval of the message.
