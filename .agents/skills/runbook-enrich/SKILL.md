---
name: runbook-enrich
description: Fill in the metadata of a runbook that a person wrote by hand - badges, synonyms, missing template sections, N/A in empty Related sections, Changelog and Last Updated - without changing the steps. Use when the user says "enrich", "clean up", "fix the format of" or "add synonyms to" a runbook, or after they add or paste a runbook that does not follow the template.
---

# Runbook Enrich

Bring a hand-written runbook up to the repository format. Add metadata. Do not rewrite the content.

## Input

The user can start the skill with `/runbook-enrich [<path> | <project> | all]`.

- A path: enrich that file.
- A project name: enrich each runbook in `projects/<project>/`.
- `all` or nothing: find the runbooks that need it. Use these commands. They work in PowerShell, cmd and bash:
  ```
  git grep -L --untracked -F "<!-- synonyms:" -- "projects/*/*/*.md"
  git grep -L --untracked -F "## Changelog" -- "projects/*/*/*.md"
  git grep -L --untracked -F "![type: " -- "projects/*/*/*.md"
  ```
  `-L` lists the files that do **not** contain the text. `--untracked` also checks new files that are not committed.

For more than 5 files, list them and ask the user to confirm before you start.

## What you may change

Read `AGENTS.md` (`## Badges`, `## Synonyms`, `## Changelog`, `## Images`) and the template for the runbook type. The type comes from the folder: `incidents` → `incident`, `deployments` → `deployment`, `rollbacks` → `rollback`, `setup` → `setup`.

Do these in order:

1. **Front matter.** If the file starts with YAML front matter (`---`), move its values into badges, then delete the front matter.
2. **Title.** If there is no `#` title, make one from the file name. Ask the user to confirm it.
3. **Badges.** Add the missing badges, and fix wrong ones, with the exact format and colors in `AGENTS.md`:
   - `type`: from the folder.
   - `Owner`: from `projects/<project>/README.md` if the runbook has none.
   - `service`, `environment`, `tag`: from the services, environments and tools the text names. Use names that other runbooks in the project already use (check `INDEX.md`).
   - `severity` (incidents only): do not guess. If the text does not say it, write `TODO` in your report and ask the user.
   - Fix the URL escaping: `-` becomes `--`, a space becomes `%20`.
4. **Synonyms.** Generate the `<!-- synonyms: ... -->` line by the rules in `AGENTS.md`. Base it on the title, Symptoms, error messages, services and steps. If a line exists, keep its entries and add only what is missing.
5. **Sections.** Compare the `##` sections with the template.
   - Rename a section that clearly matches a template section. Example: `## Fix` → `## Resolution`, `## Rollback steps` → `## Steps`.
   - Move sections into the template order.
   - Add each missing section. Fill it from the text if the information is already in the runbook. Otherwise write `TODO: <question>`.
   - Put a section that matches no template section into the closest template section, under a `###` heading. Do not delete text.
6. **Related sections.** Put `- N/A` in an empty `## Related` or `## Related INC/RITMs` section. Move ticket numbers (`INC...`, `RITM...`) from the text into `## Related INC/RITMs` in the `- [INC0012345](<URL>): <short description>, <YYYY-MM-DD>` format. If there is no URL or date, write `TODO` for it.
7. **Changelog.** If there is no `## Changelog`, add one. For the first entry, use the date of the first commit of the file:
   ```
   git log --diff-filter=A --format=%as -- <path>
   ```
   If the file is not committed, use today's date. Write `- <date>: Created <short description>`.
   Then add `- <today>: Enriched metadata to the runbook format` at the top, and set `Last Updated` to today. If you changed only the synonyms, add no entry.
8. **Images.** Check that each image link points to a file that exists and follows the image path rules. Do not move or rename images. Report the problems.

## What you must not change

- Do not change, add or remove steps, commands, expected results or warnings.
- Do not fix a command that looks wrong. Report it.
- Do not invent commands, hosts, contacts, ticket numbers or severities. Use `TODO:`.

## Report

Show the result in this order:

1. The list of changes, one line each.
2. The synonyms line, because GitHub hides it.
3. The `TODO:` items you added, and the questions for the user (severity, title, ticket URLs).
4. **Content suggestions** (not applied): steps with no expected result, commands that look wrong, warnings that come after the step they apply to, secrets or customer data in the text. Mark them "Not applied".

Then ask: "Save these changes?" After the user agrees, save the files and use the `runbook-commit` skill. Use the type `docs` and the description `enrich <slug> metadata`, for example `docs(checkout-web): enrich redis-latency metadata`.
