#!/usr/bin/env bash
# SessionStart hook — surfaces the agents/status.md "DO NEXT" block into every
# fresh agent context. Prints from the top of status.md up to the
# <!-- END-DO-NEXT --> sentinel. Silent if the file or sentinel is absent.
#
# Wired via .claude/settings.json (SessionStart). Cross-platform: runs anywhere
# bash is available (Linux, macOS, WSL, and git-bash on Windows).
set -euo pipefail

# Resolve the repo root. Prefer git (handles worktrees); fall back to walking up
# from this script's location (agents/scripts/ -> repo root).
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
if root="$(git -C "${script_dir}" rev-parse --show-toplevel 2>/dev/null)"; then
  :
else
  root="$(cd "${script_dir}/../.." && pwd -P)"
fi

status="${root}/agents/status.md"
[[ -f "${status}" ]] || exit 0

out=""
while IFS= read -r line || [[ -n "${line}" ]]; do
  # Stop at the sentinel line — a line whose first non-space chars are an HTML
  # comment containing END-DO-NEXT. (A prose mention of the token won't match,
  # since those lines don't start with `<!--`.)
  trimmed="${line#"${line%%[![:space:]]*}"}"
  [[ "${trimmed}" == "<!--"*"END-DO-NEXT"* ]] && break
  out+="${line}"$'\n'
done < "${status}"

# Only print if there's non-whitespace content above the sentinel.
if [[ -n "${out//[$' \t\n']/}" ]]; then
  printf '\n'
  printf '════════════ WORK TRACKER (agents/status.md) ════════════\n'
  printf '%s' "${out}"
  printf '═══════════════════════════════════════════════════════════\n'
  printf 'Full tracker: %s  ·  reconcile with /status before you finish or compact.\n' "${status}"
fi
