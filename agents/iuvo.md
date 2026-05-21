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

### Patterns conformance is enforced, not asserted

The pre-commit hook includes the [`patterns-conformance-review`](https://github.com/iuvonauts/skills/tree/main/skills/patterns-conformance-review) skill as a mandatory gate. For every file in the target repo that carries a `<!-- @canonical PAT-* -->` header, the skill builds a per-file review pack and the parent agent dispatches a focused sub-agent that compares the file against the Context7 doc for the pattern. The sub-agent returns one of three strict JSON shapes (`conforms` / `diff` / `needs_human`). Any returned diff is applied in a temp commit, the full security suite re-runs, and the diff is reverted on regression.

**Risk-based test prerequisite.** The sub-agent classifies each returned `diff` as `low` / `medium` / `high` risk:

- `low` — mechanical hardening (pin a tag to a SHA, add `set -euo pipefail`, switch hash algo, escape input). Applied without a test prerequisite.
- `medium` — small isolated behavior shift. Applied; an advisory finding is recorded if the file has no tests.
- `high` — substantial rewrite, signature change, or >30% body change. Requires existing test coverage on the file. If no tests exist, the refactor is refused and the finding becomes "add tests for `<file>` before commit."

Newly-added files (`git diff --cached --diff-filter=A`) skip the test prerequisite at any risk level — there's no existing behavior to preserve.

**Batch-end verification.** Diffs are applied as a batch (one commit per file); the full security-scan re-runs ONCE at the end of the batch; offending commits are reverted (`git revert`) if any gate regresses. Per-diff suite re-runs do not scale.

**No bypass flag.** Unlike other steps, `patterns-conformance` has no `SECURITY_TOOLS_SKIP_*` env var. The escape hatches are the sub-agent's `needs_human` reply (recorded in the audit trail) and the high-risk-no-tests refusal (which forces tests to grow first for substantive refactors). This is intentional: a bypass would let "tagged but not conformant" code land, which is exactly the weakness this gate exists to close.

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
