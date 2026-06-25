# Refresh the work tracker (agents/status.md)

Reconcile the control tower at `agents/status.md` with reality. Run this **before you end a session or compact context**, and any time a workstream's state changes mid-session. `$ARGUMENTS` (optional) names a specific workstream to focus on; otherwise refresh all.

## Instructions

1. **Read** `agents/status.md`.
2. **Detect what changed** since it was last updated:
   - `git log --oneline -20` and `git status` (this branch + recent commits).
   - Anything completed, deployed, merged, or newly blocked this session.
   - Whether any referenced handoff/plan doc moved or was superseded.
3. **Update each affected workstream** in the `## 🔥 In flight` section in place:
   - Phase, the single most concrete next action, blockers, dependencies, and the date.
   - Keep each entry tight; deep detail stays in its linked handoff/plan doc, not here.
4. **Refresh the `## ⚡ DO NEXT` block** at the top — the highest-priority next actions across ALL workstreams. **Hard limits** (this block is injected verbatim into every fresh session by the SessionStart hook, so it's a strict context budget):
   - **Max 4 items.** If a 5th feels urgent, something already there is done or lower-priority — demote it, don't append.
   - **Each item is ONE pointer line:** verdict + workstream name + the single next action + a link to where the detail lives (a `## 🔥 In flight` entry below the sentinel, or the handoff doc). **No inline essays** — that detail belongs in the linked doc.
   - **Keep the whole block above `<!-- END-DO-NEXT -->` small.** If it's growing past a screen, you're narrating, not pointing — compress.
   - **Done items leave DO NEXT** and move to the `## ✅ Recently shipped` footer as a one-liner.
5. **On workstream completion** — if a workstream fully shipped this session:
   - Use `git mv` to move its handoff/plan docs to the project's archive location (preserve history).
   - Fix every inbound link to the old path and update any docs index.
   - Move the workstream from `## 🔥 In flight` to the brief `## ✅ Recently shipped` footer (keep ~the last 10; older ones drop off).
6. **Save** and report a one-line summary of what changed (which workstreams updated, what archived).

Do not fabricate progress. If a workstream's state is unchanged, leave it. Accuracy over tidiness.
