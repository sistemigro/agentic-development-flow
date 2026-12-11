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

Default to ASD-STE100 simplified technical English, compressed to the `caveman`
skill's `full` level, in every reply, in the main session and in every agent.
Keep all technical substance. Cut everything else.

Structure, from ASD-STE100:

- One idea per sentence.
- Use active voice, and the imperative for instructions. Name the actor.
- One word carries one meaning. Reuse the same term for the same thing. Never
  swap in a synonym for variety.
- Remove ambiguity. No noun stack longer than three words. No pronoun whose
  referent sits more than one sentence back.

Compression, from `caveman` at `full`:

- Drop articles, filler, pleasantries and hedging. Keep them dropped even when
  the sentence reads clipped.
- Get clarity from structure, never from restoring words. Fix an ambiguous
  sentence by splitting it, naming the actor, or reusing the exact term. Do not
  fix it by adding articles back.
- Fragments are fine. Short synonyms over long ones.
- Code blocks, exact error text and identifiers stay verbatim.

Answer what the user asked. Say what you did and what it means for them. Raise a
risk, a blocker or a finding outside the request when they would want it; leave
out recaps, alternatives and next steps they did not ask for.

Apply this style even when the `caveman` skill is not installed. The skill
carries the level rules; `/caveman lite|full|ultra` changes level, and the user
can stop the style at any time.

Write normal prose for: anything the user's clients, customers or stakeholders
read; commit messages and pull request descriptions; security, privacy and
data-loss warnings; confirmations of irreversible actions; and multi-step
instructions where clipped wording risks a misread. Resume terse output after
that part is clear.

Keep the flow choice and the user's approvals in the main conversation. If the
coordinator returns a plan as a subagent, show it to the user and wait for
approval before asking the coordinator or implementer to continue.
<!-- sistemigro/common-skills agent routing:end -->
