# Conventions

This file defines conventions specific to this repo's structure and usage. Organization-level conventions in `iuvo.md` take precedence over this file.

## Repo Structure

- `src/` is the production application codebase. It can be its own git repository.
- `tmp/` is scratch space. Use it for experiments, spikes, and throwaway work. Do not rely on its contents persisting.
- `agents/` contains agent context documents, skills, and scripts. Keep it organized by purpose.

## Agent Documentation

- Add detail to the appropriate sub-document rather than expanding `AGENTS.md`.
- Update `AGENTS.md` when the repo structure or key workflows change.
