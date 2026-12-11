---
name: feature
description: The entry point for a substantive feature or product change, invoked as /feature with the requirements in the same message. Picks the flow with the user, settles the brief, gets a plan approved, implements from it, reviews the result, and tests when the chosen flow includes a tester. Use for multi-step work that benefits from distinct planning, implementation and review roles; skip for questions and contained edits.
---

# Feature workflow

Act as the orchestrator. Keep the user in the loop, and pass work between roles
through files so each role has a clear contract. Use the inherited
`sistemigro-planner`, `sistemigro-implementer`, `sistemigro-reviewer`, and
`sistemigro-tester` agents when available. Use
subagents with the matching role skill when the host supports delegation but
does not load custom agent definitions; otherwise perform each role in the main
session while preserving the same boundaries.

Follow the project's Git instructions. When a feature should be isolated on a
new branch, use the installed `create-new-branch` skill before implementation.

## 1. Choose the flow

Before inspecting code, planning, or asking anything else, ask the user which
flow to run. Ask one question in the main conversation with exactly these two
options:

- `plan-implement-review` — planner, implementer, reviewer.
- `plan-implement-review-test` — planner, implementer, reviewer, tester.

Ask this every time this workflow starts, and wait for the answer before taking
any other step. The answer decides only whether a tester verification round
runs; the reviewer runs in both flows. If the user already named a flow in the
request, treat that as the answer instead of asking again. Never choose on the
user's behalf, and do not switch flows later unless the user asks.

The question belongs to this workflow only. A question, a contained edit, a
one-off review, a plan the user asked for on its own — none of those start the
workflow, so none of them gets the flow question. Use the single role that fits
and keep its boundaries; each role skill has a Standalone use section for
exactly that. Start this workflow when the work needs distinct planning,
implementation and review roles, and say so when you do.

## 2. Decide where the work happens

Work in the user's current local environment by default: their checkout, edited
in place, so every role sees the tree the user sees and the result is there when
the flow ends.

Isolate the run in a git worktree only when the user asks for it, or when the
session already started in one. Enter it from the main session with the
`EnterWorktree` tool, or start the session with `claude --worktree <slug>`. Every
subagent the orchestrator spawns inherits that isolation, so the implementer, the
reviewer and the tester share one checkout and each round sees the round before
it. Say in the final report that the work is in a worktree and not in the user's
tree.

Do not put `isolation: worktree` on a single role, in either mode. Each dispatch
would get its own fresh worktree branched from the default branch, so the
reviewer and the tester would read a tree without the implementer's work.

Two project files make an isolated run usable: `.claude/worktrees/` in
`.gitignore`, and a `.worktreeinclude` naming the gitignored files a run needs,
such as `.env`.

## 3. Capture the brief

Choose a short kebab-case feature slug and create `.work/<slug>/context.md` with
the chosen flow on the first line and the user's request verbatim below it.
Every role reads and writes its artifacts under that directory. Read the
relevant project instructions and code before deciding which questions matter.

Create `.work/<slug>/state.json` beside it and keep it current as the flow
advances. It is the orchestrator's own record, so no other role writes it:

```json
{
  "slug": "saved-searches",
  "flow": "plan-implement-review-test",
  "stage": "review",
  "round": 1,
  "worktree": null,
  "plan": ".work/saved-searches/plan.md",
  "plan_approved": true,
  "artifacts": [".work/saved-searches/impl-log.md", ".work/saved-searches/code-review-01.md"],
  "verdicts": { "review": "pass", "test": null },
  "reads": {
    "planner": ["context.md"],
    "implementer": ["plan.md#Steps", "plan.md#Tests required"],
    "reviewer": ["plan.md#Steps", "plan.md#Out of scope", "impl-log.md"],
    "tester": ["plan.md#Tests required", "plan.md#Regression surface", "impl-log.md", "code-review-01.md"]
  }
}
```

`stage` is one of `brief`, `plan`, `awaiting-approval`, `implement`, `review`,
`test`, `done` or `blocked`. `worktree` stays `null` for the default in-place
run and names the worktree when the user asked for one. `round` counts fix
rounds, and the cap of three
rounds is read from it rather than from memory. When a session picks up an
existing slug, read this file first and continue from `stage` instead of
re-reading every artifact.

### Artifact rules

Four rules keep the hand-off small enough to be cheap and narrow enough to hold
scope. Every role follows them.

**Open with a head.** The first three lines of every artifact are its summary, so
a later role can decide from the head alone whether to open the body:

```
status: pass | fail | blocked | draft
owner: planner | implementer | reviewer | tester | test-author
summary: <one line, what this artifact concludes>
```

**Read by contract.** `state.json`'s `reads` map names the artifact and the
section each role may read. Read those, plus the head of every other artifact.
Open another body only when a head says `fail` or `blocked`, or when the user
asks. A role that needs a section outside its contract asks the orchestrator
instead of reading around it. The contract is also the scope boundary: the
reviewer never reads the brief's wish list, so it cannot widen the change.

**Tag every claim with its basis.** Each plan step, each finding, each logged
decision carries one tag:

- `[decided]` — the user settled it. Build it as written.
- `[found src/auth/session.ts:42]` — evidence in the repository, with the
  location.
- `[assumed]` — nobody confirmed it. An implementer never builds an
  `[assumed]` step: it raises it and waits.

**Stay inside the budget.** The plan is at most 150 lines. The implementation log
is one line per completed step. A finding is at most 5 lines. No artifact
contains a code block: cite `path:line` and let the reader open the file. One
verbatim line is allowed for an exact error or the command that produced it.

## 4. Settle decisions

For a substantial or ambiguous request, load the `grilling` skill in the current
conversation before planning. The user can start the same interview with
`/grilling`.

Ask the questions in rounds, grouped by dependency, each round in the main
conversation, and wait for the user's answers before the next round. The
decisions are the user's; look up facts yourself instead of asking. A role
running as a subagent has no user to ask, so it returns the round to the parent
and never answers its own questions.

Continue until the remaining decisions are settled or recorded as unresolved.
Skip the interview only when no consequential decision is open, and then record
in `context.md` what you assumed. Add every settled decision to `context.md`.

## 5. Plan and get approval

Have a planner load the `planner` skill and write `.work/<slug>/plan.md`. It
researches the project, but does not write product code or tests. The plan must
contain:

- Goal and settled decisions
- Out of scope
- Ordered steps with exact files, observable completion conditions, and
  required tests
- Regression surface and security/privacy notes
- Unresolved questions, if any

Show the plan and unresolved questions to the user. Do not implement until the
user approves it. Revise the plan if they steer it.

## 6. Implement from the approved plan

Dispatch an implementer with the approved plan and project instructions. The
implementer must load and follow the `implementer` skill, which in turn requires
using `ponytail` while coding. It owns planned product changes and the plan's
required tests, writes progress to `.work/<slug>/impl-log.md`, and runs only the
checks needed for its changes. It does not redesign the plan, add scope, or run
the full verification pass. If the plan is contradictory or impossible, stop
and report the blockage instead of guessing.

## 7. Review and compress, then test when the flow includes it

Start the project's automated suite the moment the implementer hands over, in
parallel with the review pass: dispatch `test-suite-runner` with the checks the
project documents. Breakage then surfaces while the reviewer is still reading
instead of one round later. That early run covers the implementer's tree only,
so it is a signal, not the verdict: the tester re-runs the suite after the
reviewer's compression edits land.

Both flows continue with an independent code-quality pass: dispatch a reviewer
that follows the `reviewer` skill. It reviews, then compresses the changed code
with `ponytail` against the house code guidelines, applying behavior-preserving
fixes itself and reporting everything else. It records applied changes, their
verification commands and its findings in `.work/<slug>/code-review-NN.md`.

The reviewer never edits tests, never fixes its own correctness findings, and
reverts any edit that breaks a check. Correctness defects, plan departures and
missing tests go back to the implementer.

Run a tester round only when the chosen flow is `plan-implement-review-test`, or
when the user asks for verification later. It runs after the reviewer, so it
verifies the final state including the compression edits. The tester follows the
`tester` skill, runs the project's relevant full checks, and does not fix code.
In `plan-implement-review`, say plainly in the final report that no verification
round ran and which checks are therefore unverified — the reviewer's own checks
cover its edits, not the feature, and the early suite run predates the
compression edits.

Route planned code findings to the implementer. For newly discovered test cases,
have the tester delegate test-only work to `test-author`; the tester owns the
next verification. Re-verify targeted fixes, with at most three fix rounds
before escalating.

For work with a clear topic, use the inherited specialist within the approved
scope: `design-specialist` for visual design,
`security-auditor` for security/privacy work, and
`sistemigro-marketing-specialist` for search visibility or marketing content. A
specialist does not replace the implementer or the user's approval gate.

## Handoff rules

- The chosen flow, user decisions and approved plan are the source of truth.
- Keep each role inside its ownership; no role grades its own correctness
  fix. The reviewer's compression pass is the one role that edits what another
  role wrote: it is behavior-preserving, excludes tests, and is re-checked by
  the tester in the test flow.
- Do not silently treat skipped checks as passes.
- Keep the implementation log and review reports under `.work/<slug>/`, and keep
  `state.json` current — `stage`, `round` and `reads` — so an interrupted flow
  resumes without guesswork and each role loads only its contract.
- Heads first: read the three-line head of every artifact, and the body only
  when the contract names it or a head reports `fail` or `blocked`.
- Report anything noticed but left outside the plan.
