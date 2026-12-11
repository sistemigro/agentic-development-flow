#!/usr/bin/env bash
# Install the configured skills and agents, then initialize Playwright.
#
# Usage: install-all.sh [--global] [--no-rtk] [--no-te] [list-file]
#   list-file defaults to skills.txt next to the setup skill.
#   --no-rtk skips the RTK command-output compressor.
#   --no-te skips TokenEconomizer.
#
# With --global, skills, agents and routing instructions install at user scope
# and apply to every project. Playwright is skipped in that mode: it writes a
# .playwright/ directory and browser config for one project, so it stays a
# per-project step.
set -uo pipefail

main() {
  local here list skills_status playwright_status rtk_status te_status scope rtk te
  local -a scope_args=() positional=()
  here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

  scope="project"
  rtk="yes"
  te="yes"
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --global) scope="global"; shift ;;
      --no-rtk) rtk="no"; shift ;;
      --no-te) te="no"; shift ;;
      *) positional+=("$1"); shift ;;
    esac
  done
  if [[ "$scope" == "global" ]]; then
    scope_args+=(--global)
  fi

  list="${positional[0]:-$here/../skills.txt}"

  echo "→ installing shared skills and native agents ($scope scope)"
  if bash "$here/install-skills.sh" ${scope_args[@]+"${scope_args[@]}"} "$list"; then
    skills_status=0
  else
    skills_status=$?
    echo "✗ skills or agent installation reported failures" >&2
  fi

  playwright_status=0
  if [[ "$scope" == "global" ]]; then
    echo "→ skipping Playwright (per-project step; run install-playwright.sh from a project root)"
  else
    echo "→ setting up Playwright"
    if bash "$here/install-playwright.sh"; then
      playwright_status=0
    else
      playwright_status=$?
      echo "✗ Playwright setup failed" >&2
    fi
  fi

  rtk_status=0
  if [[ "$rtk" == "no" ]]; then
    echo "→ skipping RTK (--no-rtk)"
  else
    echo "→ setting up RTK command-output compression"
    if bash "$here/install-rtk.sh"; then
      rtk_status=0
    else
      rtk_status=$?
      echo "✗ RTK setup failed" >&2
    fi
  fi

  te_status=0
  if [[ "$te" == "no" ]]; then
    echo "→ skipping TokenEconomizer (--no-te)"
  else
    echo "→ setting up TokenEconomizer"
    if bash "$here/install-tokeneconomizer.sh"; then
      te_status=0
    else
      te_status=$?
      echo "✗ TokenEconomizer setup failed" >&2
    fi
  fi

  if [[ $skills_status -eq 0 && $playwright_status -eq 0 && $rtk_status -eq 0 && $te_status -eq 0 ]]; then
    echo "✓ $scope setup complete for Claude Code, Codex, and Cursor"
    return 0
  fi

  echo "Setup finished with errors; fix the reported issues and rerun this command." >&2
  return 1
}

main "$@"
