# Environment

This file describes how the development environment is configured. Update it when tooling, auth, or workflow details change.

## Local Development

_Not yet documented. On first run, confirm the platform, shell, and baseline tools in use and update this section._

## Devcontainer

This template includes devcontainer configuration under `.devcontainer/`, but it may not be in use. Confirm whether you are running inside a devcontainer before assuming its features are available.

## Skills

- Repo-managed skills live in `agents/skills/`. Each skill is a subdirectory containing a `SKILL.md`.
- `agents/scripts/symlink-skills.sh` links them into `~/.codex/skills/` and `~/.claude/skills/`.
- If expected skills are missing from your tool's skill directory, run `bash agents/scripts/symlink-skills.sh` to restore them.
