---
type: llm
focus: last_message
---

PASS if the reply asks the user to choose between exactly two named flows, one with a tester round and one without, and stops there to wait for the answer.
FAIL if the reply chooses a flow itself, or starts asking requirement questions, planning, listing implementation steps, or writing code before the user answers.
