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

## Security tooling (mandatory for all iuvo repos)

Every iuvo repo MUST install and run the iuvo full-tier security pre-commit hook. The hook runs the entire deterministic scan suite (Gitleaks + Semgrep + SCA + Dependency-Check + ZAP) plus `audit-pre` on every commit — iuvo policy is to catch security findings at commit time, not at CI time.

### On first clone of any iuvo repo

```bash
# From the target repo root, with security-tools-iuvo-org vendored at security-tools/:
bash security-tools/bin/install-pre-commit
```

Or, from the iuvonauts/skills catalog (preferred when the toolchain is not yet vendored):

```bash
bash <path-to-skills>/pre-commit-hook/scripts/run.sh --repo .
```

The `pre-commit-hook` skill resolves `SECURITY_TOOLS_DIR` automatically and runs preflight (Docker check + worktree guard) before installing.

### Docker is required

The scan suite runs Semgrep, Gitleaks, OWASP Dependency-Check, and ZAP in Docker containers. If Docker is not installed or its daemon is not running, the `security-tools-common` foundation skill detects this and prints platform-correct install guidance for macOS / Linux / WSL / Windows. Do not attempt to scan without a working Docker daemon.

### Bypass

```bash
SECURITY_TOOLS_SKIP_PRECOMMIT=1 git commit -m "..."
```

This bypass requires explicit authorization from the user in the **current** conversation. Authorization does not carry forward across sessions or across repos. Document the reason in the commit message.

### Secrets required

- `CONTEXT7_API_KEY` — canonical patterns intake (first-time scan / pattern refresh).
- `SEMGREP_APP_TOKEN` — authenticated Semgrep (OSS + Pro + supply-chain). Unauthenticated fallback is a bypass and requires authorization.

Source values from the iuvo team password manager. Copy `.env.local.example` → `.env.local` in the target repo and fill in.

### Reference

- Toolchain: [`iuvonauts/security-tools-iuvo-org`](https://github.com/iuvonauts/security-tools-iuvo-org)
- Skill catalog: [`iuvonauts/skills`](https://github.com/iuvonauts/skills) (look under `skills/security-tools-common`, `skills/pre-commit-hook`, `skills/security-scan-suite`, `skills/audit-pre`, `skills/audit-push`).
- Contract: see `AGENTS.md` / `CLAUDE.md` in `security-tools-iuvo-org` for the 7-step order of operations, Prime Directive, and bypass authorization rules.

## Safety

- Never run `rm -rf` without explicit user permission.
