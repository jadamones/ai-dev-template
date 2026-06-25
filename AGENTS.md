# Agent Working Notes

This is a template repo for AI-assisted development. It scaffolds a workspace structure, agent documentation, and optional devcontainer support so users can start building with coding agents quickly.

This file is the entry point for agent context. It stays short and points to focused sub-documents under `agents/`. As the project grows, add detail to those files rather than expanding this one.

## About This Template

- This repo is the **development environment**, not the application. Production code belongs in `src/`.
- The default workflow is direct local use on WSL, Linux, or macOS.
- An optional devcontainer is available under `.devcontainer/` for containerized development.
- Host-level bootstrap (installing tools, configuring shells) is outside this repo's scope.
- For library or API questions, consult up-to-date documentation tools rather than relying on training data.
- Organization conventions in `agents/iuvo.md` take precedence over project-level conventions.

## Repo Structure

| Path | Purpose |
|---|---|
| `AGENTS.md` | Agent context entry point (this file) |
| `agents/overview.md` | Project goal, scope, and key paths |
| `agents/environment.md` | Dev environment setup, auth, and tooling |
| `agents/iuvo.md` | iuvo organization conventions |
| `agents/conventions.md` | Project-level code and documentation norms |
| `agents/workflow.md` | Delivery loop, status tracking, and handoffs |
| `agents/status.md` | Work tracker / control tower (drives the SessionStart banner) |
| `agents/outstanding.md` | Backlog and open questions |
| `agents/skills/` | Repo-managed agent skills |
| `agents/scripts/` | Shared automation scripts |
| `.claude/` | Claude Code settings (hooks) and slash commands |
| `src/` | Production application code |
| `.devcontainer/` | Optional containerized dev environment |

## Workflow & Status

Non-trivial work follows a **plan → blueprint → adversarial review → code** loop, and
in-flight state is tracked in [`agents/status.md`](agents/status.md) — whose DO NEXT
block is surfaced into every fresh session by a `SessionStart` hook in
`.claude/settings.json`. See [`agents/workflow.md`](agents/workflow.md).

## Skills Setup

Repo-managed skills in `agents/skills/` need to be symlinked into each tool's home directory. The devcontainer does this automatically on attach. For local development, run:

```bash
bash agents/scripts/symlink-skills.sh
```

Org-level skills — including `plan-blueprint-workflow`, `review-plan`, `codex-review`,
and `handoff` (referenced in [`agents/workflow.md`](agents/workflow.md)) — live in the
[`iuvonauts/skills`](https://github.com/iuvonauts/skills) catalog. Check there before
writing a new skill; see [`agents/workflow.md`](agents/workflow.md#bringing-in-org-skills)
for how to pull one into a project.
