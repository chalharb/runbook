---
name: runbook-search
description: Search all projects for a runbook, a known issue, an error message, an alert or a procedure. Use when the user describes a problem, pastes an error, or asks "is there a runbook for X", "how do we deploy/roll back/set up X".
---

# Runbook Search

Find the runbooks that match the user's problem, across all projects in `projects/`.

## Steps

Work in this order. Each step uses fewer tool calls than reading files. Stop as soon as you have a clear best match.

1. Get the search terms from the request: error text, alert name, ticket number, service, project, type (incident, deployment, rollback, setup), severity.
2. **Read `INDEX.md`.** It has a `## <project>` heading for each project, and under it one row for each committed runbook: type, severity, title, services, tags, synonyms, Last Updated and tickets. The link in each row also shows the project. Use it for:
   - a ticket number (for example `INC0012345` or `RITM0004567`),
   - a filter on type, severity, service, tag or project ("all sev1 incidents", "rollbacks for postgres"),
   - a vague question in plain words ("users get logged out", "site is slow"). Match the words against the title, tags and synonyms columns. Also try your own synonyms of the user's words.
   - the list of what exists.

   For these questions, the index is often the full answer. Open no runbook files.
3. **Search the text with snippets.** For error messages, alerts and symptoms, search the runbook text. Get the matching lines with context in one call, so you do not need to open each file:
   ```
   git grep -n -i -F --untracked --heading --break -C2 "<exact error text>" -- projects
   ```
   If there are no matches, search the keywords:
   ```
   git grep -n -i -E --untracked --heading --break -C1 "<word1>|<word2>" -- projects
   git grep -n -i -F --untracked --heading --break -C1 --all-match -e "![type: incident]" -e "<word>" -- projects
   ```
   `--untracked` also finds new runbooks that are not in `INDEX.md` yet. `-F` is needed for badge text, because `[` is special in a pattern.
   `git grep` works the same in bash, zsh, PowerShell and cmd. Do not use `grep`, `xargs`, `find` or `Select-String`. They do not exist on every system.
4. **Rank from the snippets.** Rank the matches in this order:
   1. Exact match in `## Symptoms` or `## When to Roll Back`.
   2. Match in the `#` title, or in a `service`, `tag` or synonym in `INDEX.md`.
   3. Match in the body.
5. **Open only the best 1 or 2 runbooks** to give the steps. Do not read the other matches.
6. Also check the same issue in other projects. A fix in one project can apply to another. The snippets and `INDEX.md` already show all projects.

## Output

Give a list, best match first:

```
1. projects/<project>/<type>/<slug>.md — <title> (severity, last updated)
   Why: <the line that matched>
```

Then give the first 3 steps of `## Resolution` (or `## Steps`) of the best match.

- If the `Last Updated` badge date is more than 180 days old, say so.
- If nothing matches, or the matches cover only part of the problem, say so. Then offer a ready command to build the missing runbook, in its own code block, so the user can copy it:

  ```text
  /runbook-builder <project> <type>: <short title>
  ```

  - `<project>` is the folder name in `projects/`. Use `new` if the project does not exist.
  - `<type>` is `incident`, `deployment`, `rollback` or `setup`.
  - `<short title>` names the gap in the user's words. Example: `/runbook-builder checkout-web incident: Redis latency in production`.
  - Give one code block for each missing runbook, 3 at most. Leave out a part you do not know. Do not guess a project.
- Do not invent a fix that is not in a runbook. Mark your own suggestions as "Not from a runbook".
