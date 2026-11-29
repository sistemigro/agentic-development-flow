# Design principles

Source: HIG `design-principles` (reintroduced June 8, 2026) and WWDC26 session
250, "Principles of great design". There is no formula for combining them —
leaning into one often means compromising another, and resolving that tension
is the design work. Use them to break ties, not as a checklist.

## Purpose — make something meaningful

- Ask at every stage what the product is for and whether the design serves it.
- Prioritize the few features people actually came for; make those great.
- Investigate existing solutions and avoid re-creating them. Define what sets
  this product apart and let the design express that.

## Agency — let people do things their own way

- Stay out of the way. Get people to the task or content; the best designs are
  unobtrusive and present only when needed.
- Offer choices instead of a predetermined path. Let people dive in and explore
  at their own pace; guided flows must be skippable and escapable.
- Offer forgiveness: easy undo for anything, including send, change and delete.
- Double-check genuinely destructive actions — and only those. Interruptions are
  for preventing disaster, not for routine confirmation.

## Responsibility — act in people's best interest

- Privacy is the starting point. Ask for data at the moment its purpose is
  obvious, never at launch "just in case", and only for what the product needs.
- Be transparent about what is collected and why; give a rationale with every
  permission request.
- Ask the hard questions about each feature: how could this be misused, who
  could be harmed, how is that prevented.
- For AI features, assume the model will sometimes be wrong or unexpected. A
  recipe app that knows about an allergy must not be able to suggest the
  allergen. Add previews, confirmations and disclaimers — and remove a feature
  entirely when the risk outweighs the value.

## Familiarity — build on what people know

- Use metaphors people already hold, pitched between too literal and too
  abstract, and make them behave as the metaphor predicts.
- Never repurpose an established symbol (a trash can that does not delete), and
  do not take creative liberty with icons for common actions.
- Things that look the same must behave the same. One button navigating,
  another toggling, another opening a modal with no visible distinction destroys
  the pattern.
- Keep placement consistent across screens and devices so people stop thinking
  about where things are.

## Flexibility — adapt to diverse contexts and needs

- Support the contexts people are actually in: same feature at home, on a run,
  while driving. Each device deserves a solution that uses what makes it unique.
- Design for the range of ages, languages, expertise and assistive technology in
  the audience; treat accessibility as a priority from the start.
- Preserve context as the design adapts: consistent positions, natural
  transitions.
- Where no single layout serves everyone, let people personalize — rearrange or
  hide controls they never use.

## Simplicity — be clear and direct

- Simple is not minimal. Burying functionality in one place looks minimal and is
  not simple.
- Be concise: plain language, no jargon, no redundancy, fewer steps.
- Be clear: build hierarchy with order, spacing and contrast so the most
  important thing on screen is the most obvious. A clear screen answers "what do
  I pay attention to", "what can I interact with", "how do I interact".
- Sometimes simpler means adding: a play/pause control that also shows position
  and remaining time gives people what they need to decide.
- Every element earns its place. Distill data into graphics or summaries where
  that communicates faster.

## Craft — care about every detail

- Quality sets the tone: a button that waits before responding, jittery
  scrolling, misaligned icons, a layout that breaks on rotation all read as
  rushed and make people doubt the product's results.
- The ingredients are good materials: fonts that hold up across devices, colors
  that adapt across light and dark, clear iconography, responsive animation with
  immediate natural feedback, reliable SDKs.
- Prototype early, iterate, discard what does not work, test in real conditions.
- Shipping is not the finish line. Keep the design current with new platform
  capabilities and patterns.

## Delight — make it human

- Decide the emotion the experience should produce, then reinforce it through
  the design. Delight is not confetti added at the end.
- Create defining moments: even a button press or an error message can carry
  character consistent with the product.
- Never let the pursuit of delight obstruct the core purpose.
- Delight is the sum of everything else done right — agency, safety, familiar
  metaphors, adaptability.

## Applying them to a decision

When two options both look defensible, name which principles each serves and
which it costs. State that trade-off in the plan or the review finding instead
of asserting a preference: "option A costs agency (no way back) to buy
simplicity (one less screen)" is a decision the user can make; "A is cleaner"
is not.
