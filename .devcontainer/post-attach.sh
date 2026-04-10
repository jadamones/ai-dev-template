#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"

if ! git config --global --get-all safe.directory | grep -Fx -- "${ROOT}" >/dev/null 2>&1; then
  git config --global --add safe.directory "${ROOT}"
fi

bash "${ROOT}/agents/scripts/symlink-skills.sh"

if command -v gh >/dev/null 2>&1 && gh auth status -h github.com >/dev/null 2>&1; then
  gh auth setup-git >/dev/null 2>&1 || true
fi
