---
name: runbook-search
description: Search all projects for a runbook, a known issue, an error message, an alert or a procedure. Use when the user describes a problem, pastes an error, or asks "is there a runbook for X", "how do we deploy/roll back/set up X".
---

# Runbook Search

Find the runbooks that match the user's problem, across all projects in `projects/`.

## Steps

1. Get the search terms from the request: error text, alert name, service, project, type (incident, deployment, rollback, setup).
2. If the user gives a ticket number (for example `INC0012345` or `RITM0004567`), search for it first. It finds the runbook that lists that ticket in `## Related INC/RITMs`.
3. Search the exact text first. Use your built-in search tool if you have one. With a shell, use `git grep`. It works the same in bash, zsh, PowerShell and cmd on macOS, Linux and Windows:
   ```
   git grep -i -l -F --untracked "<exact error text>" -- projects
   ```
4. If there are no matches, search each keyword. Filter on the badge alt text (see `## Badges` in `AGENTS.md`). Use `-F`, because `[` is special in a pattern:
   ```
   git grep -i -l -E --untracked "<word1>|<word2>" -- projects
   git grep -i -l -F --untracked --all-match -e "![type: incident]" -e "<word>" -- projects
   git grep -i -l -F --untracked -e "![service: <service>]" -- projects
   git grep -i -l -F --untracked -e "![severity: sev1]" -- projects
   ```
   Do not use `grep`, `xargs`, `find` or `Select-String`. They do not exist on every system.
5. Read each match. Rank the matches in this order:
   1. Exact match in `## Symptoms` or `## When to Roll Back`.
   2. Match in the `#` title or a `service` or `tag` badge.
   3. Match in the body.
6. Also check the same issue in other projects. A fix in one project can apply to another.

## Output

Give a list, best match first:

```
1. projects/<project>/<type>/<slug>.md — <title> (severity, last updated)
   Why: <the line that matched>
```

Then give the first 3 steps of `## Resolution` (or `## Steps`) of the best match.

- If the `Last Updated` badge date is more than 180 days old, say so.
- If nothing matches, say so. Offer to create a runbook with the `runbook-builder` skill.
- Do not invent a fix that is not in a runbook. Mark your own suggestions as "Not from a runbook".
