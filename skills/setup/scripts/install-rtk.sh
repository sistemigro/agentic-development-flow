#!/usr/bin/env bash
# Install the RTK command-output compressor and register its agent hook.
#   https://github.com/rtk-ai/rtk
#
# RTK is a local binary, not a skill: a hook rewrites `git status` to
# `rtk git status`, so the agent reads a summary instead of the full output. It
# never blocks a command, passes exit codes through, and `rtk bypass <cmd>` runs
# anything unfiltered.
#
# The hook is registered at user scope, so one run covers every project.
# Only the free Apache-2.0 CLI is installed: no pipelines, which can route file
# content to other models, and no rtk-proxy daemon, which is BUSL-1.1 and sits
# in the provider API path.
#
# Usage: install-rtk.sh
set -uo pipefail

if command -v rtk >/dev/null 2>&1 && rtk gain >/dev/null 2>&1; then
  echo "→ rtk $(rtk --version 2>/dev/null | head -1) already installed"
else
  echo "→ installing rtk"
  if command -v brew >/dev/null 2>&1; then
    brew install rtk >/dev/null 2>&1 || true
  fi

  if ! command -v rtk >/dev/null 2>&1; then
    if command -v curl >/dev/null 2>&1; then
      curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
    else
      echo "✗ neither brew nor curl is available; install rtk manually:" >&2
      echo "  https://www.rtk-ai.app/docs/getting-started/installation/" >&2
      exit 1
    fi
  fi
fi

if ! command -v rtk >/dev/null 2>&1; then
  echo "✗ rtk is still not on PATH; open a new shell or install it manually:" >&2
  echo "  https://www.rtk-ai.app/docs/getting-started/installation/" >&2
  exit 1
fi

# Another crates.io package is also called rtk. The savings dashboard is the
# cheap way to tell them apart.
if ! rtk gain >/dev/null 2>&1; then
  echo "✗ the rtk on PATH has no 'gain' command, so it is a different tool." >&2
  echo "  Remove it and install this one: https://github.com/rtk-ai/rtk" >&2
  exit 1
fi

echo "→ registering the agent hook at user scope"
if rtk init -g </dev/null; then
  echo "✓ rtk ready; restart the agent, then check savings with 'rtk gain'"
else
  echo "✗ 'rtk init -g' failed; register the hook manually:" >&2
  echo "  https://www.rtk-ai.app/docs/getting-started/quick-start/" >&2
  exit 1
fi
