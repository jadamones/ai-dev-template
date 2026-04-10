# iuvo Conventions

These are organization-level conventions for iuvo. They take precedence over project-level conventions when there is a conflict.

## Git & GitHub

- Push to the `iuvonauts` GitHub org. Do not push to a personal repo unless the user explicitly requests it.
- Do not let local changes pile up. Push regularly.
- Do not commit directly to `main`. Work on branches and merge via pull request. Only commit to `main` if the user expressly requests it.
- Use conventional commits (e.g., `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`).
- Commit between major changes. Do not let multiple unrelated changes accumulate in a single commit.

## Naming

- Always write "iuvo" in lowercase. Never capitalize it as "Iuvo" or "IUVO".

## Code & Documentation

- Favor small, readable changes with clear intent.
- Add comments only when the logic is non-obvious.
- Keep documentation concise and skimmable.
- Use documentation lookup tools for library/API questions rather than relying on training data.
- Use static analysis tools when available and summarize actionable findings.

## Skills

- Check the `iuvonauts/skills` repo for existing org-level skills before creating new ones.

## Versioning

- Use semantic versioning (semver) for releases.
- Maintain a changelog in `src/`.

## Safety

- Never run `rm -rf` without explicit user permission.
