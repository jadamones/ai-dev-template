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
| `agents/iuvo.md` | Iuvonauts organization conventions |
| `agents/conventions.md` | Project-level code and documentation norms |
| `agents/status.md` | Current project state and blockers |
| `agents/outstanding.md` | Backlog and open questions |
| `agents/skills/` | Repo-managed agent skills |
| `agents/scripts/` | Shared automation scripts |
| `src/` | Production application code |
| `.devcontainer/` | Optional containerized dev environment |

## Skills Setup

Repo-managed skills in `agents/skills/` need to be symlinked into each tool's home directory. The devcontainer does this automatically on attach. For local development, run:

```bash
bash agents/scripts/symlink-skills.sh
```
