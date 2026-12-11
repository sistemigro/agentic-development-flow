#!/usr/bin/env bash
# Update every installed skill to its latest version, then refresh the agents
# and the routing block from the versions that came down.
#
# Usage: update-skills.sh [--global] [--prune] [--discover]
#   --global    update the user-scope install instead of this project's
#   --prune     also remove skills deleted upstream
#   --discover  also install skills newly added to a tracked source
#
# The whole body lives in main() on purpose: the update overwrites this very
# file. Bash reads a script incrementally, but it must parse all of main()
# before executing anything, so the file is fully read before the update starts.
set -uo pipefail

main() {
  local here scope update_status agent_status
  local -a update_args=(update -y) extra=()
  here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

  scope="project"
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --global) scope="global"; shift ;;
      --prune) extra+=(--prune); shift ;;
      --discover) extra+=(--discover); shift ;;
      *) echo "Unknown option: $1" >&2; return 2 ;;
    esac
  done

  if [[ "$scope" == "global" ]]; then
    update_args+=(--global)
  else
    update_args+=(--project)
  fi
  update_args+=(${extra[@]+"${extra[@]}"})

  echo "→ updating installed skills ($scope scope)"
  if npx -y skills "${update_args[@]}" </dev/null; then
    update_status=0
  else
    update_status=$?
    echo "✗ skill update reported failures" >&2
  fi

  # The update may have replaced this skill, so render from what is on disk now.
  echo "→ refreshing agents and routing instructions"
  local -a agent_args=()
  [[ "$scope" == "global" ]] && agent_args+=(--global)
  if bash "$here/install-agents.sh" ${agent_args[@]+"${agent_args[@]}"}; then
    agent_status=0
  else
    agent_status=$?
    echo "✗ agent or routing refresh failed" >&2
  fi

  echo
  echo "Installed skills and their sources:"
  if [[ "$scope" == "global" ]]; then
    npx -y skills list -g </dev/null || true
  else
    npx -y skills list </dev/null || true
  fi

  if [[ $update_status -eq 0 && $agent_status -eq 0 ]]; then
    echo "✓ $scope update complete"
    return 0
  fi

  echo "Update finished with errors; fix the reported issues and rerun." >&2
  return 1
}

main "$@"
