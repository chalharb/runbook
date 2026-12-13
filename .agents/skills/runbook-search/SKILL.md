---
name: runbook-search
description: Search all projects for a runbook, a known issue, an error message, an alert or a procedure. Use when the user describes a problem, pastes an error, or asks "is there a runbook for X", "how do we deploy/roll back/set up X".
---

# Runbook Search

Find the runbooks that match the user's problem, across all projects in `projects/`.

## Steps

1. Get the search terms from the request: error text, alert name, service, project, type (incident, deployment, rollback, setup).
2. Search the exact text first. Use your built-in search tool if you have one. With a shell, use `git grep`. It works the same in bash, zsh, PowerShell and cmd on macOS, Linux and Windows:
   ```
   git grep -i -l -F --untracked "<exact error text>" -- projects
   ```
3. If there are no matches, search each keyword. Search front matter fields to filter:
   ```
   git grep -i -l -E --untracked "<word1>|<word2>" -- projects
   git grep -i -l --untracked --all-match -e "^type: incident" -e "<word>" -- projects
   git grep -i -l --untracked -e "^services:.*<service>" -- projects
   ```
   Do not use `grep`, `xargs`, `find` or `Select-String`. They do not exist on every system.
4. Read each match. Rank the matches in this order:
   1. Exact match in `## Symptoms` or `## When to Roll Back`.
   2. Match in `title`, `services` or `tags`.
   3. Match in the body.
5. Also check the same issue in other projects. A fix in one project can apply to another.

## Output

Give a list, best match first:

```
1. projects/<project>/<type>/<slug>.md — <title> (severity, last_reviewed)
   Why: <the line that matched>
```

Then give the first 3 steps of `## Resolution` (or `## Steps`) of the best match.

- If `last_reviewed` is more than 180 days old, say so.
- If nothing matches, say so. Offer to create a runbook with the `runbook-builder` skill.
- Do not invent a fix that is not in a runbook. Mark your own suggestions as "Not from a runbook".
