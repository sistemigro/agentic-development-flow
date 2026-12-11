#!/usr/bin/env bash
# Install TokenEconomizer and configure it for this setup.
#   https://github.com/microsoft/TokenEconomizer
#
# It learns from a repository's past sessions and cuts three kinds of repeated
# waste: facts the agent keeps rediscovering (micro-skills), tool definitions a
# repository never uses (tool pruning), and turns stuck in a failing loop (the
# loop guard). It leaves the agent's model and code alone, and what it learns
# stays in ~/.tokeneconomizer.
#
# House configuration, applied globally:
#   toolprune=propose   a deny rule waits for approval instead of being written
#                       by itself, because our agents already declare narrow
#                       tool lists and a rarely-used role can look unused
#   microskills=on      off upstream; it is the mechanism that pays here, since
#                       every verification round otherwise rediscovers how to
#                       run this project's checks
#   loopguard           left at its default, on
#
# The plugin runs from the clone, so the clone must stay where this puts it.
#
# Usage: install-tokeneconomizer.sh [--dir <clone path>]
set -uo pipefail

main() {
  local clone te python_major python_minor
  clone="${HOME}/.tokeneconomizer-src"

  while [[ $# -gt 0 ]]; do
    case "$1" in
      --dir) clone="${2:?--dir needs a path}"; shift 2 ;;
      *) echo "Unknown option: $1" >&2; return 2 ;;
    esac
  done

  if ! command -v python3 >/dev/null 2>&1; then
    echo "✗ Python 3.10 or newer must be on PATH for TokenEconomizer." >&2
    return 1
  fi
  python_major="$(python3 -c 'import sys; print(sys.version_info[0])' 2>/dev/null)"
  python_minor="$(python3 -c 'import sys; print(sys.version_info[1])' 2>/dev/null)"
  if [[ -z "$python_major" || "$python_major" -lt 3 ]] ||
     { [[ "$python_major" -eq 3 ]] && [[ "${python_minor:-0}" -lt 10 ]]; }; then
    echo "✗ Python ${python_major:-?}.${python_minor:-?} is too old; TokenEconomizer needs 3.10 or newer." >&2
    return 1
  fi

  if ! command -v claude >/dev/null 2>&1; then
    echo "✗ the claude CLI is not on PATH; TokenEconomizer installs as a Claude Code plugin." >&2
    return 1
  fi

  if [[ -d "$clone/.git" ]]; then
    echo "→ updating the clone at $clone"
    git -C "$clone" pull --ff-only >/dev/null 2>&1 ||
      echo "  could not fast-forward the clone; leaving it as it is"
  else
    echo "→ cloning TokenEconomizer into $clone"
    if ! git clone --depth 1 https://github.com/microsoft/TokenEconomizer.git "$clone" >/dev/null 2>&1; then
      echo "✗ clone failed" >&2
      return 1
    fi
  fi

  te="$clone/plugin/scripts/te"
  if [[ ! -x "$te" ]]; then
    echo "✗ the plugin launcher is missing at $te" >&2
    return 1
  fi

  echo "→ registering the plugin with Claude Code"
  claude plugin marketplace add "$clone" </dev/null >/dev/null 2>&1 ||
    echo "  marketplace already registered"
  if ! claude plugin install tokeneconomizer@tokeneconomizer </dev/null; then
    echo "✗ 'claude plugin install tokeneconomizer@tokeneconomizer' failed" >&2
    return 1
  fi

  echo "→ applying the house configuration"
  local failed=0
  "$te" config set toolprune=propose --global </dev/null || failed=1
  "$te" config set microskills=on --global </dev/null || failed=1
  if [[ $failed -ne 0 ]]; then
    echo "  could not write every setting; set them from the agent instead:" >&2
    echo "    /tokeneconomizer:config set toolprune=propose --global" >&2
    echo "    /tokeneconomizer:config set microskills=on --global" >&2
  fi

  echo
  echo "Two steps are yours, inside Claude Code:"
  echo "  1. trust the folder when asked, then run /tokeneconomizer:status"
  echo "  2. once per machine, and after each Claude Code update:"
  echo "     /tokeneconomizer:toolprune refresh-catalog"
  echo
  echo "A proposed deny list waits for /tokeneconomizer:toolprune apply."
  echo "'/tokeneconomizer:config' prints every setting in effect."
  echo "✓ TokenEconomizer installed; restart the agent"
}

main "$@"
