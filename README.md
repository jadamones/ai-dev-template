# AI Dev Template

A starter template for AI-assisted development. It provides a workspace structure, agent documentation scaffold, and optional devcontainer support so you can start building with coding agents quickly.

This is the development environment, not the application. Your production code belongs in `src/`.

## Getting Started

1. Create a new repo from this template or clone it.
2. Put your application code in `src/`.
3. Open in your editor or terminal of choice.

## Repo Layout

```
.
├── AGENTS.md                  # Agent context entry point
├── README.md                  # This file
├── agents/
│   ├── overview.md            # Project goal, scope, key paths
│   ├── environment.md         # Dev environment details
│   ├── iuvo.md                # iuvo conventions
│   ├── conventions.md         # Project-level conventions
│   ├── status.md              # Current state and blockers
│   ├── outstanding.md         # Backlog and open questions
│   ├── skills/                # Repo-managed agent skills
│   └── scripts/               # Shared automation scripts
├── src/                       # Production application code
├── .claude/                   # Claude Code config (shim to AGENTS.md)
└── .devcontainer/             # Optional containerized dev environment
```

## Agent Documentation

Agent context lives in `AGENTS.md` and the `agents/` directory. The structure is designed to scale — add detail to the sub-documents rather than growing `AGENTS.md` itself. See `AGENTS.md` for the full breakdown.

## Environment Setup

Agents are instructed via `agents/environment.md` to confirm and document the development environment on first run, and to self-heal skill symlinks if they are missing. The devcontainer handles this automatically on attach.

## Devcontainer

An optional devcontainer is included under `.devcontainer/`. It provides a consistent environment with Codex, GitHub CLI, Claude Code, and Docker-outside-of-Docker support. Host `~/.codex` and `~/.claude` directories are bind-mounted in so agent config and history persist across rebuilds.
