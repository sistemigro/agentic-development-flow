<!-- sistemigro/common-skills agent routing:start -->
## Sistemigro agent routing

Use the installed Sistemigro agents proactively based on the user's request. The
user does not need to name an agent or invoke a skill to activate this workflow.

- For substantial, multi-step feature or product work, delegate coordination to
  `sistemigro-feature`. The user's normal entry point is the `feature` skill
  invoked as `/feature` with the requirements in the same message, but the
  coordinator works the same way when routing sends work to it directly.
- The coordinator's first step is to ask the user which flow to run:
  `plan-implement-review` or `plan-implement-review-test`. It waits for that
  answer before planning and never chooses for the user.
- For a plan-only request, use `sistemigro-planner`. For implementation, use
  `sistemigro-implementer` once the user has approved the plan.
- `sistemigro-reviewer` runs in both flows, after the implementer. It reviews,
  then compresses the changed code with `ponytail`, applying behavior-preserving
  quality fixes itself and routing correctness defects back to the implementer.
  `sistemigro-tester` runs when the chosen flow is
  `plan-implement-review-test`, or when the user asks for a test round later,
  and always after the reviewer so it verifies the compressed state.
- For focused security/privacy or marketing/search work, use
  `security-auditor` or `sistemigro-marketing-specialist`.
- On design-heavy planning, the planner delegates design-system discovery to
  `design-specialist`; on design-sensitive implementation, the
  implementer asks it for scoped recommendations; on design verification, the
  tester delegates a read-only audit to it. The specialist does not edit
  implementation files when delegated.
- During verification, the tester delegates new, unplanned test cases to
  `test-author`. The tester also delegates suite execution and only
  the other auditors relevant to the changed scope.

- Every role also works on its own, without `/feature` and without the flow
  question. Send a plan or approach request to `sistemigro-planner`, a coding
  request to `sistemigro-implementer`, a review, critique or cleanup to
  `sistemigro-reviewer`, a does-this-work question to `sistemigro-tester`, and a
  test request to `test-author`. Each role skill has a Standalone use section:
  the role keeps its boundaries, skips the `.work/<slug>/` artifacts, and
  reports in the conversation. Reserve the whole workflow for work that needs
  the distinct roles.

Do not delegate contained edits, simple questions, or routine work when an agent
would add overhead; load the matching role skill in the current session instead.
Do not ask the flow question for work that small.
Respect the user's approvals and scope. If a host cannot
spawn a named profile, read its definition from the setup skill's `agents/`
directory (commonly `.agents/skills/setup/agents/`, `.claude/skills/setup/agents/`,
or `skills/setup/agents/` in this repository) and follow that role in the
current session or pass those instructions to an available general-purpose
subagent. Continue without asking the user to invoke a skill or name the agent
as a workaround.

## Sistemigro response style

Use `caveman full` in main chat and worker replies, even without the skill.
Answer first. Default to one sentence or up to three short bullets. Include
only the result, material check outcome, or blocker. Skip routine narration.
Keep evidence in required deliverables. Expand when the user asks for detail.

Use active voice, one idea per sentence, and consistent technical terms.
Drop filler and articles. Preserve exact identifiers and errors. Honor user
style overrides. Use normal prose for external copy, commits, PRs, warnings,
irreversible confirmations, and instructions that need full sentences for clarity.

Keep the flow choice and the user's approvals in the main conversation. If the
coordinator returns a plan as a subagent, show it to the user and wait for
approval before asking the coordinator or implementer to continue.
<!-- sistemigro/common-skills agent routing:end -->
