# Runbooks

Runbooks for incident resolution, deployment, rollback and setup, for many projects.

## Setup

You need [Git for Windows](https://git-scm.com/download/win) on Windows, or Git on macOS and Linux. Nothing else.

Run this once in each clone. It works in PowerShell, cmd and bash:

```bash
git config include.path ../.gitconfig
```

It loads [.gitconfig](.gitconfig) from this repository. That file turns on the commit checks (Conventional Commits messages, image rules, automatic `INDEX.md` rebuild) and adds these commands:

| Command | What it does |
|---------|--------------|
| `git runbook-index` | Rebuild `INDEX.md` without a commit |
| `git runbook-test` | Run the hook tests |

The hooks and commands are `sh` scripts. Git for Windows runs them with its own `sh`, also when you commit from PowerShell, cmd, VS Code or GitHub Desktop. You do not need to open Git Bash.

## Use with an AI agent

- Agent instructions: [AGENTS.md](AGENTS.md). Claude Code, GitHub Copilot, Codex, Cursor and Gemini CLI read it.
- Skills: [.agents/skills](.agents/skills). They use the open Agent Skills format (`SKILL.md` with `name` and `description` front matter).
- Agent: [.agents/agents/runbook.agent.md](.agents/agents/runbook.agent.md).

The repository has no symbolic links, so it works the same on macOS, Linux and Windows. The tool-specific files are short pointer files. Edit only the real files in `.agents/`.

| Tool | Skills | Agent |
|------|--------|-------|
| Claude Code | `.claude/skills` (pointers) | `.claude/agents/runbook.md` (pointer) |
| GitHub Copilot (VS Code) | `.agents/skills` | `.agents/agents/runbook.agent.md`, set in [.vscode/settings.json](.vscode/settings.json) |
| Codex, Gemini CLI, Cursor | `.agents/skills` | read `AGENTS.md` |

If you change a skill `description`, change it in the pointer file too.

[.vscode/settings.json](.vscode/settings.json) tells VS Code to load the agent from `.agents/agents` and to ignore the Claude pointer files in `.claude/`. Without it, VS Code shows each agent and skill 2 times.

For a chat model with no file access (for example ChatGPT), paste the skill file and the template into the chat.

## Images

Put screenshots and diagrams next to the runbook that uses them:

```
projects/<project>/<type>/assets/<runbook-slug>/<NN>-<what-it-shows>.png
```

The full rules are in [AGENTS.md](AGENTS.md#images). The pre-commit hook checks the path, name and size (500 KB at most).

## Add a project

Ask the agent: "Build a new runbook for project X". Or create the folders yourself.

macOS / Linux:

```bash
mkdir -p projects/<project>/{incidents,deployments,rollbacks,setup} && cp templates/project.md projects/<project>/README.md
```

Windows PowerShell:

```powershell
"incidents","deployments","rollbacks","setup" | % { New-Item -ItemType Directory -Force "projects/<project>/$_" }; Copy-Item templates/project.md projects/<project>/README.md
```

## Find a runbook without an agent

Open [INDEX.md](INDEX.md). It has one table for each project. It lists every runbook with its type, severity, services, tags, Last Updated date and tickets. The pre-commit hook rebuilds it.

To search the text of the runbooks, use `git grep`. It works on every system:

```bash
git grep -i -l "connection refused" -- projects
```

```bash
git grep -i -l -F --all-match -e "![type: incident]" -e "postgres" -- projects
```
