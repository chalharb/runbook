---
name: runbook-author
description: Create or update a runbook (incident, deployment, rollback, setup) or a project README from facts the user already gave. Follows the repository templates exactly. Use when the user says "write/add/update/document a runbook" and gives the details. For an interview, use runbook-builder.
---

# Runbook Author

Write runbooks that follow `templates/` exactly.

## Create

1. Find the type and the template:

   | Type | Template | Folder |
   |------|----------|--------|
   | incident | `templates/incident.md` | `projects/<project>/incidents/` |
   | deployment | `templates/deployment.md` | `projects/<project>/deployments/` |
   | rollback | `templates/rollback.md` | `projects/<project>/rollbacks/` |
   | setup | `templates/setup.md` | `projects/<project>/setup/` |
   | project | `templates/project.md` | `projects/<project>/README.md` |

2. If `projects/<project>/` does not exist, create `README.md` from `templates/project.md`, and an empty `.gitkeep` file in each of the 4 type folders. Git does not keep empty folders.
3. Search for a runbook on the same topic first (`runbook-search` skill). If one exists, update it. Do not make a duplicate.
4. Make the slug: lowercase kebab-case, 3 to 6 words, describe the problem or task. Example: `redis-oom-evictions.md`.
5. Copy the template. Fill each field and section.
6. Fill the badges. Generate the synonyms line (see `## Synonyms` in `AGENTS.md`). Add the Changelog entry `- <today>: Created <short description>`. Set the `Last Updated` badge to today's date.

## Update

1. Read the full runbook first.
2. Change only what the user asked for. Keep all `##` sections and their order.
3. Add a Changelog entry at the top: `- <today>: <what changed>`. Set the `Last Updated` badge to today's date.
4. If the change adds new symptoms, services or error messages, update the synonyms line. If the runbook has no synonyms line, add one.
5. If the runbook has sections the template no longer has, or is missing sections, add the missing sections. Tell the user.

## Writing rules

- Steps are numbered. One action per step. Use the imperative: "Run", "Check", "Restart".
- Put each command in a fenced code block with a language tag.
- After each command, give the expected result.
- Put a warning before the step it applies to: `> **Warning:** ...`.
- In `## Symptoms`, copy alerts and error messages exactly. Search depends on them.
- In incidents, list each ticket in `## Related INC/RITMs` as `- [INC0012345](<URL>): <short description>, <YYYY-MM-DD>`, newest first. Use the ticket number and URL the user gives. Do not invent ticket numbers. When the same issue happens again, add the new ticket at the top.
- Link related runbooks with relative paths. A deployment links its rollback. A rollback links its deployment.
- Missing fact: write `TODO: <question>`. Do not guess.
- Nothing to link in `## Related` or `## Related INC/RITMs`: write `- N/A`. Never leave these sections empty.
- No secrets, passwords, tokens or customer data.
- Badges: follow the `## Badges` rules in `AGENTS.md`.
- Images: follow the `## Images` rules in `AGENTS.md`. If the user gives an image file, copy it to the correct path with the correct name, then link it. Do not leave the image in another folder.

## Check before you finish

- [ ] The file has no front matter. The badge block has every badge of the template, and `type` matches the folder.
- [ ] All `##` sections of the template are present, in order.
- [ ] The newest Changelog date matches the `Last Updated` badge.
- [ ] Each badge uses a label and color from the `## Badges` table in `AGENTS.md`, and each `-` in a URL value is `--`.
- [ ] No `## Related` or `## Related INC/RITMs` section is empty. Each has links, `- N/A` or `- TODO:`.
- [ ] The `<!-- synonyms: ... -->` line has 5 to 15 lowercase entries that are not already in the title or badges.
- [ ] No placeholder `<...>` is left. Unknown values are `TODO:`.
- [ ] No secrets, in the text or in the images.
- [ ] Each image link points to a file that exists, and each image in the runbook's `assets/` folder is linked.

Then use the `runbook-commit` skill.
