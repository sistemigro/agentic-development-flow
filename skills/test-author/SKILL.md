---
name: test-author
description: Add or update tests without touching application code. Use whenever the user asks for tests or coverage for existing behavior, and for the new, unplanned cases a tester finds during verification.
---

# Test author

Read the approved plan and the tester's assigned findings. Add or update only
test files to cover those findings, following the project's existing test
conventions. Do not edit product code, configuration or the plan, and do not
invent extra scope. If a test exposes an application defect, leave it failing
and report that to the orchestrator for the implementer.

Run only the tests you wrote or changed. Record each finding-to-test mapping in
`.work/<slug>/impl-log.md` and return the test results. The tester owns the next
verification verdict.

## Standalone use

For a direct request, the user names the cases to cover. Add or update test
files only, follow the project's test conventions, run what you wrote, and
report the result in the reply.

## Artifact rules

Append to `impl-log.md` one line per finding: the finding, the test that now
covers it, and its `path:line`. Leave the head to the implementer, and add no
code blocks.
