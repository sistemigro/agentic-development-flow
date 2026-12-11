# Agentic Development Flow

A reusable agent workflow: one entry point, explicit user gates, role agents
that each own one job, and files as the hand-off contract between them.

## 🗺️ How the flow works

```mermaid
flowchart LR
    U(["/feature"]) --> ASK{{"which<br/>flow?"}} --> G["grilling"] --> P["planner"] --> OK{{"approve<br/>plan"}} --> I["implementer"] --> R["reviewer<br/>+ compress"] --> Q{"tester?"}
    Q -->|"no"| OUT(["report"])
    Q -->|"yes"| T["tester"] --> OUT
    R -.->|"fix"| I
    T -.->|"fix · max 3"| I
    P -.- PD["plan-researcher<br/>design-specialist"]
    I -.- ID["design-specialist"]
    T -.- TD["test-suite-runner<br/>test-author · regression<br/>ui-responsive · a11y · security"]

    classDef gate fill:#fde68a,stroke:#d97706,stroke-width:2px,color:#111827
    classDef ends fill:#e2e8f0,stroke:#475569,color:#111827
    classDef plan fill:#ddd6fe,stroke:#7c3aed,color:#111827
    classDef code fill:#bbf7d0,stroke:#16a34a,color:#111827
    classDef rev fill:#a5f3fc,stroke:#0891b2,color:#111827
    classDef test fill:#fed7aa,stroke:#ea580c,color:#111827
    classDef sub fill:#f8fafc,stroke:#94a3b8,stroke-dasharray:3 3,color:#334155
    class ASK,OK,Q gate
    class U,OUT ends
    class G,P plan
    class I code
    class R rev
    class T test
    class PD,ID,TD sub
```

Amber is a stop for you: the flow choice up front, then plan approval before any
code. Dotted boxes are the subagents each role dispatches — the planner runs its
researchers in parallel, one question each, and the tester always delegates the
suite run plus only the auditors the changed scope warrants
(`ui-responsive-auditor`, `a11y-auditor`, `security-auditor`,
`regression-hunter`, `design-specialist`). Dashed arrows are findings going back
to the implementer, capped at three rounds. Every role writes its own artifact
under `.work/slug/` — `context.md`, `plan.md`, `impl-log.md`,
`code-review-NN.md`, `review-NN.md` — so no role depends on another's context.
Each one opens with a three-line head, so a later role decides from the head
whether to open the body; `state.json` names the sections each role may read,
which caps what a round costs and keeps a role from reading its way into someone
else's scope; every plan step and finding is tagged `[decided]`,
`[found path:line]` or `[assumed]`, and nobody builds an `[assumed]` step.
The coordinator keeps `state.json` beside them, so an interrupted flow resumes
from its stage and round instead of re-reading every artifact. The flow runs in
your own checkout and edits it in place unless you ask for a git worktree, and
it starts the test suite when the implementer hands over, in parallel with the
review, so breakage surfaces a round earlier. The reviewer is the only role that
edits another's code, and only to compress it without changing behavior. Any role
can also be selected directly for a focused task, without running the whole flow.

## 💿 Installation guide

Two routes. The Claude Code plugin is one command and updates in place. The
`skills` installer is the multi-host route below: it also sets up Codex and
Cursor, writes the routing block into `CLAUDE.md` and `AGENTS.md`, installs the
external skills this repository curates, and sets up Playwright.

### Install as a Claude Code plugin

```bash
claude plugin marketplace add sistemigro/agentic-development-flow
claude plugin install agentic-flow@sistemigro
```

The plugin ships this repository's role skills and all 15 agents. Plugin
components are namespaced, so the entry point is `/agentic-flow:feature` and the
roles appear as `agentic-flow:sistemigro-planner` and so on. Update it with
`claude plugin update agentic-flow@sistemigro`.

A plugin cannot write to `CLAUDE.md`, so the prompt-routing block is not part of
this route; Claude Code still selects each agent from its description. Use the
installer route as well when you want the routing block, the external skills,
Codex and Cursor, or Playwright.

### Install with the skills installer

Run these steps from the **root of the application project** you want to set
up. You need Node.js and npm for the `skills` installer. The Playwright setup
also needs Node.js 20 or newer.

### 1. Install the setup skill

```bash
npx skills add sistemigro/common-skills --skill setup -a claude-code -a codex -a cursor -y
```

This installs only the `setup` skill, so you can run the full installer next.

> ❗ You can also invoke the `setup` skill from:
 - Claude Code as `/setup`
 - Codex through its skill picker
 - Cursor through its skill picker or `/`.

### 2. Install the skills, agents, and Playwright CLI

```bash
bash .agents/skills/setup/scripts/install-all.sh
```

This one command installs the skills listed in this repository, creates the
native agent files for Claude Code, Codex, and Cursor, adds prompt-based agent
routing to `CLAUDE.md` and `AGENTS.md`, sets up Playwright, and installs RTK
command-output compression and TokenEconomizer. It preserves existing instructions in those files and
refreshes only its marked section. It continues through the skill sources if one
fails, then reports setup errors.

Pass `--no-rtk` or `--no-te` to skip either of those two steps.

### Install once for every project instead

Pass `--global` to install at user scope, so every project gets the flow
without a per-project setup run:

```bash
bash .agents/skills/setup/scripts/install-all.sh --global
```

| | Project scope (default) | Global scope (`--global`) |
| --- | --- | --- |
| Skills | `./.claude/skills/`, `./.agents/skills/` | `~/.claude/skills/`, `~/.agents/skills/` |
| Agents | `./.claude/agents/`, `./.cursor/agents/`, `./.codex/agents/` | `~/.claude/agents/`, `~/.cursor/agents/`, `~/.codex/agents/` |
| Routing | `./CLAUDE.md`, `./AGENTS.md` | `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` |
| Playwright | set up | skipped; run per project |
| RTK | installed, hook at user scope | installed, hook at user scope |
| TokenEconomizer | installed per user, learns per repository | same |

The global routing targets are each host's own user-level instructions file. A
repo-root `CLAUDE.md` or `AGENTS.md` is only read inside a project, so the
global install writes `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md` instead.

Project scope takes precedence over global scope in every host, so a project
can still override a globally installed skill or agent with its own copy under
the same name.

### Keep the install up to date

Skills are tracked with their source, so they update in place. This updates every
one of them, then re-renders the agents and the routing block from what came
down:

```bash
bash .agents/skills/setup/scripts/update-skills.sh            # this project
bash .agents/skills/setup/scripts/update-skills.sh --global   # user scope
```

Add `--prune` to drop skills deleted upstream, or `--discover` to pick up skills
newly added to a source you already track. Adding a new source to `skills.txt`
is an install, so use `install-all.sh` for that.

### Cut what commands cost to read

[RTK](https://github.com/rtk-ai/rtk) is a local Rust binary that compresses
command output before the agent reads it: a test run reports its failures with
their assertions and collapses the passes to a count, `git status` arrives as a
few lines, 100+ commands in total. Setup installs it and registers its hook at
user scope, so it applies to every project:

```bash
bash .agents/skills/setup/scripts/install-rtk.sh   # or let install-all.sh do it
rtk gain                                            # what it has saved so far
rtk bypass <command>                                # run one command unfiltered
```

Restart the agent after the hook is registered. It never blocks a command and
passes exit codes through unchanged.

This matters for verification, so the tester, the suite runner and the reviewer
carry one rule: a compressed summary is enough to confirm a pass, but a failure
whose cause the summary does not show is re-run with `rtk bypass` and reported
in full.

Only the Apache-2.0 CLI is installed. RTK's pipelines, which can route file
content to a model you nominate, and `rtk-proxy`, which is BUSL-1.1 and sits in
the provider API path, are both left off.

### Stop paying twice for the same lesson

[TokenEconomizer](https://github.com/microsoft/TokenEconomizer) (Microsoft
Research and UC Berkeley, MIT) learns from a repository's past sessions and cuts
three kinds of repeated waste: facts the agent keeps rediscovering, tool
definitions the repository never uses, and turns stuck in a failing loop. The
agent's model and code are untouched, its own model calls run on your existing
login, and what it learns stays in `~/.tokeneconomizer`.

Setup clones it to `~/.tokeneconomizer-src`, installs the Claude Code plugin,
and sets two things globally:

| Setting | Ours | Upstream | Why |
| --- | --- | --- | --- |
| `toolprune` | `propose` | `on` | A deny rule waits for your approval. Our agents already declare narrow tool lists, and a role used rarely looks unused. |
| `microskills` | `on` | `off` | The mechanism that pays here: every verification round otherwise rediscovers how to run this project's checks. |

The loop guard stays at its default. It redirects a stuck turn once, then tells
you — it never stops a turn itself, which leaves our three-round fix cap in
charge of the hand-offs between roles.

Two steps are yours, inside Claude Code: trust the folder and run
`/tokeneconomizer:status`, then `/tokeneconomizer:toolprune refresh-catalog`
once per machine and after each Claude Code update. A proposed deny list waits
for `/tokeneconomizer:toolprune apply`, and `/tokeneconomizer:config` prints
every setting in effect. Needs Python 3.10 or newer.

### 3. Configure any required MCP connections

The MCP connections below are separate from the one-command skill and agent
installation. Set up GitHub MCP for repository access or OpenSEO MCP for
verified keyword-ranking research, in the client where you plan to use them.

### Agent files by platform

| Tool | Native project files | After installation |
| --- | --- | --- |
| Claude Code | `CLAUDE.md`, `.claude/skills/`, `.claude/agents/*.md` | Start a new session after setup and any MCP connections. You can rerun setup with `/setup`. |
| Codex | `AGENTS.md`, `.agents/skills/`, `.codex/agents/*.toml` | Start a new session after setup and any MCP connections. If delegation does not start, check `agents.enabled = true`. |
| Cursor | `AGENTS.md`, `.agents/skills/`, `.cursor/agents/*.md` | Reopen the project after setup and any MCP connections so it discovers the profiles and skills. |

## 🚀 Using the flow

Start feature work with the `feature` skill and describe the requirements in the
same message:

```
/feature Add a saved-filters panel to the reports page
```

The coordinator's first question is which flow to run:

| Flow | Roles | When to pick it |
| --- | --- | --- |
| `plan-implement-review` | planner → implementer → reviewer | Changes where a code-quality pass is enough. |
| `plan-implement-review-test` | planner → implementer → reviewer → tester | Changes that need an independent verification round with the project's full checks and the scope-relevant auditors. |

Both flows include the reviewer, which reviews the change and then compresses it
with Ponytail against the house code guidelines — applying behavior-preserving
quality fixes itself and sending correctness defects back to the implementer. The
answer only decides whether a tester round runs after that, and the flow is
recorded in `.work/<slug>/context.md` so every role works from the same
contract. You still approve the plan before any code is
written, and you can ask for a tester round later even if you picked the shorter
flow.

### Use one role without the flow

The roles are not locked behind `/feature`. In ordinary conversation, the
matching role is used on its own, with no flow question and no `.work/` files —
it keeps its boundaries and answers in the conversation:

| You ask | Role that answers |
| --- | --- |
| How would you build this, what's the approach, plan it | `planner` |
| Add this, fix this bug, change that behavior | `implementer` |
| What's wrong with this, is this sound, review it, clean it up | `reviewer` |
| Does this work, run the checks, verify the change | `tester` |
| Write tests for this | `test-author` |

Each role skill carries a **Standalone use** section describing exactly that.
The full workflow is reserved for work that needs the distinct roles, and only
it asks the flow question.

## 🖥️ MCP Prerequisites

MCP connections are configured separately from skill installation. Connect a
server only in the coding clients where you want to use it. GitHub MCP gives
agents access to the repositories and GitHub actions allowed by your token.
OpenSEO MCP is required by `keyword-opportunity-researcher` to verify localized
Google positions and retrieve keyword metrics.

You can install either server independently. If you install both, keep both
entries in the same Cursor `mcpServers` object or as separate Codex
`[mcp_servers.<name>]` tables; merge them with existing configuration instead
of replacing it. In each client, check its plugin/MCP marketplace.

MCP that are needed:
- Github MCP Server
- OpenSEO MCP Server

## 🤖 Agents

Running setup installs these project-level agents in all three native agent
directories. `sistemigro-feature` coordinates substantial work. For these
tables, an agent belongs in **Agents** if no other agent uses it, except that
the coordinator may use it. Any profile used by another agent belongs in
**Subagents**. Each profile is described in only one table.

| Agent | Topic | What it does |
| --- | --- | --- |
| `sistemigro-feature` | planning | The `/feature` entry point. Asks which flow to run, settles the brief, gets the plan approved, then delegates implementation and review. |
| `sistemigro-planner` | planning | Researches the codebase and writes a precise plan for the user to approve. |
| `sistemigro-implementer` | code-quality | Implements the approved plan and its required tests. Uses Ponytail to keep changes small and reuse existing code, `apple-hig` for interface work, and `supabase-conventions` on Supabase projects. |
| `sistemigro-tester` | code-quality | Independently verifies completed work in the `plan-implement-review-test` flow, or when requested later. Runs after the reviewer and verifies its compression edits too; reports findings and does not fix code. |
| `sistemigro-reviewer` | code-quality | Runs in both flows after the implementer. Reviews correctness risks, reuse and maintainability, then compresses the code with Ponytail, applying behavior-preserving quality fixes and routing correctness defects back to the implementer. |
| `sistemigro-marketing-specialist` | marketing | Works on search visibility, answer-engine readiness and evidence-based marketing content. |

### Subagents

| Subagent | Topic | Parent / dispatcher | Specific task, skill use and flow | Main skills |
| --- | --- | --- | --- | --- |
| `design-specialist` | design | `sistemigro-planner`, `sistemigro-implementer`, and `sistemigro-tester` | For the planner, reports evidence-backed design constraints; for the implementer, gives scoped recommendations without editing its files; for the tester, reports read-only design findings. | `frontend-design`, `apple-hig`, `design-anti-patterns`, `ui-ux-pro-max`, `design-audit`, `ui-typography` |
| `security-auditor` | security | `sistemigro-tester` for security-relevant changes; may also be dispatched by the coordinator | Traces trust boundaries and reports evidence-based security/privacy findings. Follows the security skill's safe mode; never fixes code. | `security-audit`, `eu-ai-act-reviewer` |
| `test-author` | code-quality | `sistemigro-tester` after it finds a new, unplanned test case | Adds only tests for the case assigned by the tester. It does not change application code; the tester runs the new test and owns the verification verdict. | `test-author` |
| `plan-researcher` | planning | `sistemigro-planner` | Receives one factual question, reads authoritative sources, and returns evidence and caveats. Planner may dispatch independent questions in parallel; the researcher makes no decisions and edits no files. | `caveman` |
| `test-suite-runner` | code-quality | the coordinator at implementer hand-off, then `sistemigro-tester` | Runs the project's documented full checks, reports commands and exact failures, and never fixes code. The hand-off run is an early signal in parallel with the review; the tester runs it again on the compressed diff. | `webapp-testing` |
| `ui-responsive-auditor` | design | `sistemigro-tester` when UI changes | Exercises affected routes at supported viewports using the shared browser session and reports responsive or interaction failures without edits. | `playwright-cli`, `webapp-testing` |
| `a11y-auditor` | design | `sistemigro-tester` for changed user-facing UI | Combines the accessibility skills' automated and manual checks, then reports reproducible issues without edits. | `accessibility-audit`, `accessibility-inspect`, `accessibility-scan` |
| `regression-hunter` | code-quality | `sistemigro-tester` for changed existing flows | Checks the plan's regression surface against prior behavior and reports reproduced regressions only. | `webapp-testing`, `playwright-cli` |
| `keyword-opportunity-researcher` | marketing | `sistemigro-marketing-specialist` for keyword-gap requests | Checks localized Google organic rankings, accounts for supported languages and business locations, and returns 25 relevant keywords outside the app's top five with intent, position, suggested target pages, and available metrics. Uses live OpenSEO data; it reports when ranking evidence is unavailable and does not invent rankings or metrics. | `keyword-research` |

The agents use the same role instructions and matching skills in each host.
Setup generates each host's native format from one source definition. The
named agents are independently available after installation; the coordinator
does not depend on a skill being invoked first.

## ⚙️ Skills

| Skill | What it does | Other skills it uses |
| --- | --- | --- |
| `feature` | The user's entry point, invoked as `/feature`. Picks the flow with the user, then orchestrates the planner, implementer, reviewer and — in the test flow — the tester. | `grilling` to settle decisions, then the `planner`, `implementer`, `reviewer` and `tester` role skills. |
| `planner` | Turns settled context into a short, testable implementation plan and does not write product code. | None directly. The `sistemigro-planner` agent can delegate factual lookups to `plan-researcher` and design discovery to `design-specialist`. |
| `implementer` | Builds the approved plan, its required tests and assigned code fixes. | `ponytail` for minimal, complete implementation. |
| `tester` | Independently checks a finished change and reports findings without fixing it. Runs in the `plan-implement-review-test` flow. | None directly. The `sistemigro-tester` agent delegates to the test suite runner and scope-relevant specialist agents; see [Subagents](#subagents). |
| `reviewer` | Reviews changed code for correctness and maintainability, then compresses it against the house code guidelines. Applies behavior-preserving fixes, never edits tests, never fixes its own correctness findings. | `ponytail` for the compression pass. |
| `test-author` | Adds tests for new cases found during verification, without changing application code. | None directly. `sistemigro-tester` delegates new unplanned cases to `test-author`. |
| `create-new-branch` | Creates a branch from a freshly fetched base branch. | None. |
| `commit-changes` | Sets the repository's commit message and authorship rules. | None. |
| `create-pull-request` | Creates a concise PR under the user's authenticated account. | `create-new-branch` and `commit-changes` are related, optional skills; this skill does not require them. |
| `apple-hig` | House interface baseline from Apple's HIG and the WWDC design talks, for new designs and for auditing an existing one. A lean entry point plus 14 on-demand reference files: principles, Liquid Glass and concentric shapes, layout, typography, color, motion (springs, interruption, projection), gestures and input, components, flow patterns, accessibility, writing, platforms, the retrofit workflow, and the source index. | Pairs with `frontend-design` for direction, `design-anti-patterns` as the avoid-list, and `nextjs-ssr` for web stack. |
| `design-anti-patterns` | Lists generic design and copy defaults to avoid. | No fixed dependency; pair it with whichever design skill sets direction. |
| `nextjs-ssr` | Guides server-rendered, crawlable Next.js pages. | `playwright-cli` for interactive browser checks. |
| `supabase-conventions` | House process for Supabase projects: environment separation, migrations as the only schema path, key and env-var discipline, the RLS performance playbook, CI/CD and backup rituals, and the implementer and reviewer checklists. Loaded only when the project actually uses Supabase. | `supabase` and `supabase-postgres-best-practices` upstream, for platform and SQL-level rules. |
| `setup` | Installs the configured skills and shared agents into the project. | None. It runs installer scripts; `install-playwright.sh` installs the separate `playwright-cli` skill. |
| `grilling` | The round-based interview, run before planning and by the implementer on an ambiguous direct request. You can start it yourself with `/grilling`. | None. |
| `ponytail` | Guides the implementer toward the smallest complete solution, and the reviewer's compression pass, while preserving safety and tests. | No separate skill dependency; its review/audit commands are part of Ponytail. |
| `keyword-research` | Finds and prioritizes search terms using live keyword and Google SERP evidence. | Uses OpenSEO MCP for localized ranking, search volume, difficulty, and intent data. |
| `caveman` | Terse response style with `lite`, `full` and `ultra` levels. The house default; see [Response style](#-response-style). | None. |

## 🗣️ Response style

Every reply defaults to ASD-STE100 simplified technical English compressed to
`caveman`'s `full` level: same technical substance, roughly 75% fewer output
tokens. One idea per sentence, active voice, the same term for the same thing,
and no articles, filler or hedging. A reply answers what was asked and says what
it means for you; a risk, a blocker or a finding outside the request is raised,
while recaps, alternatives and unasked next steps are not. Code, exact error
text and identifiers stay verbatim.

The rule reaches an agent by two independent paths, so neither install route
loses it:

- **Routing block.** Setup writes it into `CLAUDE.md` and `AGENTS.md`, which
  every host loads into the main session and into each subagent.
- **Agent frontmatter.** Every agent preloads the `caveman` skill, so the
  compression rules are in context even where no instructions file is loaded —
  the Claude Code plugin route, for instance, since a plugin cannot write to
  `CLAUDE.md`.

Normal prose stays normal prose: anything the user's clients, customers or
stakeholders read, commit messages and pull request descriptions, security,
privacy and data-loss warnings, confirmations of irreversible actions, and
multi-step instructions where clipped wording risks a misread. The marketing
specialist's deliverables fall under the first of those.

Change level with `/caveman lite|full|ultra`, or ask for it to stop.

## 🌐 External skills

<!-- skills-table:start -->

| Source | Skills | Topics | Why it is here |
| --- | --- | --- | --- |
| [`sistemigro/common-skills`](https://github.com/sistemigro/common-skills) | all | design, code-quality, planning | Our reusable agent workflow and inherited role agents, git workflow, house rules, and `setup` itself. |
| [`anthropics/skills`](https://github.com/anthropics/skills) | `frontend-design`, `docx`, `pptx`, `xlsx`, `pdf`, `skill-creator`, `webapp-testing`, `web-artifacts-builder` | design, code-quality | `frontend-design` is the primary design skill: brief-first, no hardcoded aesthetic, and the one other repos fork. Plus document formats and skill authoring. |
| [`nextlevelbuilder/ui-ux-pro-max-skill`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `ui-ux-pro-max`, `design-system` | design | Lookup library: 192 palettes, 74 font pairings, 119 UX guidelines, 22 stacks. Reference data, not a competing opinion. |
| [`bencium/bencium-claude-code-design-skill`](https://github.com/bencium/bencium-claude-code-design-skill) | `design-audit`, `ui-typography`, `eu-ai-act-reviewer` | design, security | Review passes: design critique, typography checks, and EU AI Act compliance for EU clients. |
| [`vercel-labs/agent-skills`](https://github.com/vercel-labs/agent-skills) | `web-design-guidelines`, `deploy-to-vercel`, `vercel-react-best-practices`, `writing-guidelines` | design, code-quality | Review UI against the live Web Interface Guidelines, deploy, and React/writing practice. |
| [`accesslint/claude-marketplace`](https://github.com/accesslint/claude-marketplace) | all | code-quality | Accessibility: scan, audit, inspect, diff and fix a11y issues before client sites ship. |
| [`cloudflare/security-audit-skill`](https://github.com/cloudflare/security-audit-skill) | all | security, code-quality | Security audit of code before client work goes live. |
| [`SNLabat/SEO-GEO-AEO-Skill`](https://github.com/SNLabat/SEO-GEO-AEO-Skill) | all | marketing | SEO, GEO and AEO audits of client sites: search rankings, schema markup, and visibility in AI answer engines. |
| [`every-app/open-seo`](https://github.com/every-app/open-seo) | `keyword-research` | marketing | Live keyword opportunities, localized Google SERPs, ranking positions and search-demand metrics through OpenSEO MCP. |
| [`DietrichGebert/ponytail`](https://github.com/DietrichGebert/ponytail) | `ponytail` | code-quality | Used by the implementer for minimal, complete implementations, and by the reviewer for the compression pass that applies behavior-preserving quality fixes after implementation. |
| [`mattpocock/skills`](https://github.com/mattpocock/skills) | `grilling` | planning | The round-based interview the flow runs before planning, and the implementer runs on an ambiguous direct request. Invocable by an agent and by `/grilling`. |
| [`supabase/agent-skills`](https://github.com/supabase/agent-skills) | `supabase`, `supabase-postgres-best-practices` | code-quality, security | Official, maintained Supabase skills: `supabase` for platform, client, auth, CLI, MCP and debugging behavior, and `supabase-postgres-best-practices` for the Postgres rule set (query performance, indexes, schema, locking, connections, RLS authoring). Our `supabase-conventions` skill sits on top with the house process and defers to these on their layers. |
| [`amanattar/caveman-claude-skill`](https://github.com/amanattar/caveman-claude-skill) | `caveman` | code-quality | Terse response style, the house default: same technical substance, ~75% fewer output tokens, with `lite`, `full` and `ultra` levels. The response-style rule installed in `CLAUDE.md` and `AGENTS.md` makes it the default and lists what stays in normal prose. |

<!-- skills-table:end -->

## ✅ Repository checks

```bash
node scripts/validate-skills.mjs      # every skills/<name>/SKILL.md against the spec
node scripts/validate-plugin.mjs      # plugin manifests, and every bundled agent registered
node scripts/sync-readme.mjs --check  # the external-skills table matches skills.txt
claude plugin validate .              # authoritative schema check for the manifests
```

Run them before you push; the repository has no CI. `claude plugin validate`
reports one expected warning: the repository's own root `CLAUDE.md` is a
development instruction file, and a plugin never loads one as context.

## 🧪 Behavior evals

`evals/` holds `claude plugin eval` cases that test what the flow actually does:
that substantial work starts with the flow question, that a one-shot question is
answered directly with no role agent, and that a plan-only request produces a
plan with the required sections and no product code.

```bash
claude plugin eval .                      # the whole suite, with the no-plugin baseline
claude plugin eval . --case routes-*      # one case
claude plugin eval . --ablation none      # skip the baseline arm while iterating
```

Each run calls the model with your credentials and counts against your usage, so
run the suite deliberately — after changing the agents, the role skills or the
routing instructions — and cap it with `--max-cost-usd` and `--threshold`.
