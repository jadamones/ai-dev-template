# Workflow

How non-trivial work moves through this repo. The intent: front-load thinking into
**reviewable artifacts** so mistakes get caught on a cheap document instead of an
expensive diff.

## Delivery loop: plan → blueprint → adversarial review → code

For any change big enough that jumping straight to code would be risky (a feature, a
refactor, a migration, a schema/API change — anything spanning multiple files or where
the wrong approach is costly to unwind):

1. **Plan** — the *what and why*. A plan doc: problem & goal, scope (in and out),
   constraints, the chosen approach (commit to one; don't enumerate options), risks and
   open questions.
2. **Blueprint** — the *how*. Files to create/modify, component & data-flow design, an
   ordered build sequence (with parallelizable tasks split so they don't collide on a
   file), and a test strategy. Concrete enough to hand to an implementer. Verify
   referenced fields/APIs actually exist before blueprinting against them.
3. **Adversarial review** — the gate before code. A structured self-review
   (completeness/gaps, current-docs best-practices, simplification) **and** an
   independent second opinion from a different model. Triage findings into the
   blueprint; prefer the smallest scoped fix. Code does not start until the blueprint
   is clean.
4. **Code** — implement to the approved blueprint, matching surrounding conventions.
   Run a review pass on the actual diff before landing. Keep changes small and commit
   between logical units.

Trivial work (typos, one-line fixes, isolated obvious bugs) skips the loop — don't
generate ceremony.

This loop is codified in org skills you can pull from the
[`iuvonauts/skills`](https://github.com/iuvonauts/skills) catalog: `plan-blueprint-workflow`
(the loop), `review-plan` (the structured-review gate), and `codex-review` (the
independent second opinion). See [Bringing in org skills](#bringing-in-org-skills).

## Status tracking

`agents/status.md` is the control tower for in-flight work. Its `## ⚡ DO NEXT` block —
everything above the `<!-- END-DO-NEXT -->` sentinel — is injected into every fresh
agent session by the `SessionStart` hook in `.claude/settings.json` (which runs
`agents/scripts/status-banner.sh`). Keep that block tight; it's a context budget.

- **During work:** update a workstream's entry when its phase, next action, or blocker
  changes.
- **Before ending a session or compacting context:** reconcile the tracker (the
  `/status` command, if present, owns the mechanics). The `PreCompact` hook reminds you.

## Handoffs

At the end of a multi-stage effort, produce a self-contained handoff doc, reconcile the
tracker so the next session's DO NEXT points at it, and emit a copy-paste pickup prompt.
The `handoff` skill in [`iuvonauts/skills`](https://github.com/iuvonauts/skills) does all
three. The bar: a fresh agent with zero conversation history could execute the next step
without re-discovery.

## Bringing in org skills

Skills in `agents/skills/` are symlinked into your agent tool's home directory
(`~/.claude/skills`, `~/.codex/skills`) by `agents/scripts/symlink-skills.sh` — the
devcontainer runs it on attach; otherwise run it manually.

To use an org skill from [`iuvonauts/skills`](https://github.com/iuvonauts/skills) in a
project, copy the skill folder into this repo's `agents/skills/` (or symlink it from a
local checkout of that repo), then re-run `agents/scripts/symlink-skills.sh`. Check the
org catalog before writing a new skill — it may already exist.
