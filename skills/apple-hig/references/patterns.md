# Flow patterns

Sources: HIG `launching`, `onboarding`, `loading`, `feedback`, `searching`,
`entering-data`, `settings`, `offering-help`, `undo-and-redo`, `drag-and-drop`,
`multitasking`, `managing-accounts`, `managing-notifications`,
`ratings-and-reviews`, `charting-data`, `privacy`, `widgets`,
`live-activities`, `notifications`, `controls`, `app-shortcuts`; WWDC26 292
("Design intuitive search experiences"), WWDC21 10126.

## Launching

- **Launch instantly.** Restore the previous state so people continue where they
  left off.
- A launch screen is required on iOS, iPadOS and tvOS and should be **nearly
  identical to the first real screen**. No text (it cannot localize or change),
  no logo, no advertising, no artistic statement. It is not onboarding and not a
  splash screen.
- Launch in the device's current orientation when both are supported.
- Download large assets in the background rather than blocking first use.

## Onboarding

- **Teach through interactivity.** People retain what they do, not what they
  read on a carousel.
- Prefer a set of context-specific tips to a single up-front flow.
- If a prerequisite flow is unavoidable, keep it brief and enjoyable and do not
  require memorization. Any separate tutorial should be optional and skippable.
- Keep onboarding about the experience itself; leave licensing and disclaimers
  to the App Store.
- Postpone nonessential setup and customization behind good defaults so people
  can start immediately.
- Integrate a permission request into onboarding only when the app genuinely
  cannot function without it — and give the rationale at that moment.
- Do not ask for ratings or purchases before people have experienced the app.
- A splash screen, if you need one, belongs at the start of onboarding, not as
  the launch screen.

## Loading

- **Show something as soon as possible.** A blank wait reads as a broken app.
- Let people keep doing other things while content loads in the background.
- Communicate that content is loading and roughly how long it will take.
- If the wait is unavoidably long, give people something useful or interesting
  to look at.
- Games may use a custom loading view where a standard progress indicator would
  feel out of place; on watchOS avoid loading indicators altogether.

## Feedback

- Integrate **status** into the interface near the item it describes rather than
  interrupting.
- Reserve **alerts** for critical, ideally actionable information.
- Warn before data loss that is unexpected *and* irreversible — and not
  otherwise.
- Confirm that a significant action completed.
- When a command cannot be carried out, say so and explain why, with a way
  forward.
- Make all feedback accessible: pair audio with haptics and visuals (see
  `gestures-and-input.md`).

## Search

- If search matters, give it a primary position — on iOS that now includes a
  dedicated Search tab.
- Make content searchable from a **single** clearly identified location.
- Show the current scope clearly, through placeholder text or a scope bar.
- Provide suggestions and recent searches, and seed an empty search with
  concrete examples of what can be searched (the blank-page problem).
- Respect privacy before surfacing search history where others might see it.
- Make content searchable in Spotlight with descriptive attributes.

## Entering data

- Get information from the system wherever possible instead of asking.
- Be clear about what data is needed and why.
- Offer choices (pickers, menus) instead of free text where you can.
- Support paste and drag and drop.
- Validate dynamically, and make required fields obvious before submission.
- Use secure fields for sensitive data; never prepopulate a password.

## Settings

- Provide defaults that give the best experience to the largest number of
  people, and minimize the number of settings.
- Respect systemwide settings; never duplicate them.
- Keep task-specific options near the task; put general, rarely changed options
  in the app's own settings area, and only the rarest in the system Settings app.
- Never use settings to collect setup information obtainable another way.

## Help and discoverability

- Let the app's actual tasks determine what help is needed; never document how
  standard components work.
- Prefer short, actionable, well-targeted tips over documentation, with rules
  that control who sees them and when.
- Keep help language and imagery consistent and inclusive.

## Undo and redo

- Make the result of undo predictable, and show what changed.
- Support multiple undo levels, and consider reverting several changes at once.
- Provide explicit undo/redo controls only when needed; never redefine the
  standard gestures.
- Describe the operation being undone briefly and precisely.

## Drag and drop

- Support it broadly, and always offer another way to do the same thing.
- Decide deliberately whether an in-app drag moves or copies.
- Support multi-item drags, allow undo, and consider spring loading.
- Offer multiple fidelities of dragged content, highest first.
- Show the drag image as soon as the touch moves about three points.

## Multitasking and background

- Pause anything requiring attention when people switch away; finish
  user-initiated tasks in the background; handle audio interruptions smoothly.
- Use notifications sparingly.

## Accounts, permissions and privacy

- Explain the benefit before asking anyone to create an account, and **delay
  sign-in as long as possible**.
- Prefer Sign in with Apple or a passkey; name the authentication method
  precisely and only when it is available in context.
- Provide a clear path to delete an account inside the app.
- Request access only to data the app actually needs, process it on device where
  possible, and ask at the moment the need is evident — not at launch.
- Write permission copy that states plainly what is used and why.

## Notifications, widgets, Live Activities and controls

- Represent urgency honestly; use Time Sensitive only for genuinely momentary
  relevance, and never for marketing. Marketing notifications need separate
  consent.
- Let people manage notification settings inside the app.
- Widgets provide glanceable information and focused interaction; Live
  Activities track something happening now; Controls expose an action worth
  taking without launching the app.
- For a control: choose a symbol that suggests the behavior, animate symbols to
  show state changes, pick a tint that fits the brand, provide hint text for the
  Action button, and include a placeholder when the title or value can vary.

## Ratings and reviews

- Ask only after demonstrated engagement, never mid-task, and do not pester.
- Prefer the system-provided prompt.

## Charts

- Use a chart to highlight something important about the data, and keep it
  simple, with details on demand.
- Prefer common chart types; if a novel chart is necessary, teach people how to
  read it.
- Add descriptive text, and make every chart accessible.
- Match the chart's size to its role and level of detail.
