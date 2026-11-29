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

Ask this every time this workflow starts, including for a small request, and
wait for the answer before taking any other step. The answer decides only
whether a tester verification round runs; the reviewer runs in both flows. If
the user already named a flow in the request, treat that as the answer instead
of asking again. Never choose on the user's behalf, and do not switch flows
later unless the user asks.

## 2. Capture the brief

Choose a short kebab-case feature slug and create `.work/<slug>/context.md` with
the chosen flow on the first line and the user's request verbatim below it.
Every role reads and writes its artifacts under that directory. Read the
relevant project instructions and code before deciding which questions matter.

## 3. Settle decisions

For a substantial or ambiguous request, invoke `grill-me` in the current
conversation before planning. Ask questions in rounds, grouped by dependency, and
continue until the remaining decisions are settled or explicitly recorded as
unresolved. Do not grill a contained change whose scope is already clear. Add
settled decisions to `context.md`.

## 4. Plan and get approval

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

## 5. Implement from the approved plan

Dispatch an implementer with the approved plan and project instructions. The
implementer must load and follow the `implementer` skill, which in turn requires
using `ponytail` while coding. It owns planned product changes and the plan's
required tests, writes progress to `.work/<slug>/impl-log.md`, and runs only the
checks needed for its changes. It does not redesign the plan, add scope, or run
the full verification pass. If the plan is contradictory or impossible, stop
and report the blockage instead of guessing.

## 6. Review and compress, then test when the flow includes it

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
cover its edits, not the feature.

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
- Keep the implementation log and review reports under `.work/<slug>/`.
- Report anything noticed but left outside the plan.
