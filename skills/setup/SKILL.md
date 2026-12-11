---
name: setup
description: Install or refresh all of Iulian's standard agent skills into the current project from the shared skills.txt list, then set up the Playwright Agent CLI, RTK command-output compression and TokenEconomizer. Use only when explicitly asked to set up, install, refresh or bootstrap skills or a project.
disable-model-invocation: true
allowed-tools: Bash(bash:*), Bash(npx:*)
---

# Setup

Installs every source listed in this skill's `skills.txt` for Claude Code,
Codex, and Cursor, renders the bundled agents into each host's native format,
adds prompt-based agent routing to project instructions, then sets up the
Playwright Agent CLI for the project and RTK command-output compression for the
user.

## Steps

1. Confirm the working directory is the project root, locate this skill's
   installer, and run the single setup script:

   ```bash
   for d in "${CLAUDE_PLUGIN_ROOT:-}" ./.agents/skills/setup ./.claude/skills/setup ./.codex/skills/setup ./.cursor/skills/setup "$HOME/.agents/skills/setup" "$HOME/.claude/skills/setup" "$HOME/.codex/skills/setup" "$HOME/.cursor/skills/setup"; do
     [ -f "$d/scripts/install-all.sh" ] && SKILL_DIR="$d" && break
   done
   bash "$SKILL_DIR/scripts/install-all.sh" "$SKILL_DIR/skills.txt"
   ```

   The loop is needed because `CLAUDE_PLUGIN_ROOT` is only set when this skill
   came from a plugin. The script installs the listed skills and native agents,
   then creates `.playwright/`, writes the CLI's skill docs to
   `.agents/skills/playwright-cli` (Codex and Cursor) and
   `.claude/skills/playwright-cli` (Claude Code), and downloads missing
   browsers. Playwright setup needs Node 20+.

   The script then installs RTK and registers its agent hook at user scope, so
   command output reaches the agent compressed. Pass `--no-rtk` to skip that
   step, or run `scripts/install-rtk.sh` on its own later.

   Last, it installs TokenEconomizer as a Claude Code plugin, cloned to
   `~/.tokeneconomizer-src`, with `toolprune=propose` and `microskills=on` set
   globally. Pass `--no-te` to skip it, or run
   `scripts/install-tokeneconomizer.sh` later. It needs Python 3.10+ and the
   `claude` CLI.

2. Report the result: which sources installed, which failed, the final
   `N installed, N failed` line, the number of shared agents installed or any
   agent name conflicts, whether `AGENTS.md` and `CLAUDE.md` routing instructions
   were added or refreshed, and whether Playwright is ready.

3. Report whether RTK installed and its hook registered, and tell the user to
   restart the agent for the hook to take effect. `rtk gain` then shows what it
   saved.

4. Report whether TokenEconomizer installed, then give the user its two manual
   steps: trust the folder and run `/tokeneconomizer:status`, then
   `/tokeneconomizer:toolprune refresh-catalog` once per machine. Say that a
   proposed deny list waits for `/tokeneconomizer:toolprune apply`.

5. For each failure, show the captured error output for that source and suggest a
   concrete fix — usually a typo in the `owner/repo` shorthand, a private
   repository needing `gh auth login`, or a `--skill` name absent from that
   source (check with `npx skills add <source> --list`).

6. Tell the user to start a new session so the newly installed skills are loaded.

## Updating an existing install

Installed skills are tracked with their source, so they update in place. Run the
updater instead of a fresh install:

```bash
bash "$SKILL_DIR/scripts/update-skills.sh"            # this project
bash "$SKILL_DIR/scripts/update-skills.sh" --global   # the user-scope install
```

It updates every tracked skill to its latest version, re-renders the agents and
the routing block from what came down, then lists each installed skill with its
source. Two optional flags: `--prune` removes skills deleted upstream, and
`--discover` installs skills newly added to a source already tracked. Report the
same way as an install: what updated, what failed, and whether the agents and
routing refreshed.

Adding a source to `skills.txt` is an install, not an update, so run
`install-all.sh` for that.

## Global installation

Pass `--global` to install once for every project instead of per project:

```bash
bash "$SKILL_DIR/scripts/install-all.sh" --global "$SKILL_DIR/skills.txt"
```

At that scope skills install to `~/.claude/skills/` and `~/.agents/skills/`,
native agents to `~/.claude/agents/`, `~/.cursor/agents/` and
`~/.codex/agents/`, and the routing block to each host's user-level
instructions file: `~/.claude/CLAUDE.md` for Claude Code and
`~/.codex/AGENTS.md` for Codex. A repo-root `CLAUDE.md` or `AGENTS.md` name is
only read inside a project, which is why the global targets differ.

Playwright is skipped in global mode. It writes a `.playwright/` directory and
browser configuration for a single project, so run
`scripts/install-playwright.sh` from a project root when that project needs it.

RTK runs in both modes. Its hook is registered at user scope with `rtk init -g`,
so one run covers every project. TokenEconomizer runs in both modes too: the
plugin and its settings are per user, and what it learns is per repository.

Project scope wins over global scope in every host, so a project can still
override a globally installed skill or agent by shipping its own copy under the
same name.

## Notes

- Installs are project scoped unless `--global` is passed. Codex and Cursor
  discover skills in `./.agents/skills/`; Claude Code discovers skills in
  `./.claude/skills/`.
- Shared agents are rendered into `./.claude/agents/` (Claude Code Markdown),
  `./.cursor/agents/` (Cursor Markdown), and `./.codex/agents/` (Codex TOML).
  Setup refreshes files managed by this repository and preserves same-name
  custom agents, reporting conflicts so they can be resolved explicitly.
- Setup adds a managed agent-routing section to the project's `AGENTS.md` and
  `CLAUDE.md`. It preserves other instructions in those files and refreshes only
  its own marked section. Those always-loaded instructions tell the host to
  select the suitable agent from the user's prompt without requiring the user
  to name an agent or invoke a skill.
- Codex custom agents inherit the parent session's available skills. Their
  instructions identify the role skills they should use; the shared skills
  remain discoverable from `./.agents/skills/`.
- Restart or open a new session in each tool after setup so it discovers the
  new skills and agents. Codex multi-agent support is enabled by default; if
  the project or user Codex config disables it, set `agents.enabled = true`.
