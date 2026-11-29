# Navigation and components

Sources: HIG `tab-bars`, `toolbars`, `sidebars`, `split-views`, `tab-views`,
`sheets`, `modality`, `alerts`, `action-sheets`, `popovers`, `menus`,
`context-menus`, `buttons`, `pop-up-buttons`, `pull-down-buttons`,
`lists-and-tables`, `collections`, `page-controls`, `search-fields`, and the
selection/input and status component pages; WWDC22 10001 ("Explore navigation
design for iOS"), WWDC25 356, WWDC24 10147.

## Choosing a navigation model

- **Tab bar** — flat, peer sections people switch between frequently. The
  default for iOS apps.
- **Hierarchical push** — drilling into content; the back swipe must work.
- **Sidebar + detail (split view)** — regular-width iPad and Mac. Sidebar and
  tab bar are now one navigational language that scales with the canvas.
- **Page-by-page** — ordered, non-hierarchical content with a page control.
- **Modal** — a self-contained task interrupting the current flow.

## Tab bars

- A tab bar is **for navigation, never for actions**.
- Keep it visible as people navigate; hiding it makes people lose their place.
- Use as few tabs as the hierarchy needs, weighing added complexity against
  frequency of use. Avoid overflow tabs — the number visible depends on device
  size and orientation.
- **Never disable or hide a tab**, even when its content is unavailable; an
  unstable tab bar makes the app feel unpredictable.
- Always label tabs; use SF Symbols so icons adapt across contexts.
- Badge a tab only for genuinely new, critical information.
- If the content layer is colorful, prefer a monochrome tab bar appearance, and
  avoid label colors close to the content behind them.
- iOS provides a dedicated bottom Search tab; accessory views hold persistent
  features (playback controls), never screen-specific actions.

## Toolbars

(Navigation bar guidance now lives here — there is no separate navigation-bars
page.)

- Choose items deliberately; a crowded toolbar is a signal to cut, not to
  shrink. Push lower-priority actions into a **More** menu.
- Prefer system symbols without borders; prefer standard components, whose
  corner radii are already concentric with the bar.
- Use the **prominent** style for the single key action (Done, Submit) to create
  one clear focal point.
- Standard placement: leading edge for back/sidebar controls, center for common
  controls and optionally the title, trailing edge for persistent items,
  inspector toggles and optionally search.
- Group items by function and frequency; keep navigation controls and critical
  actions (Done, Close, Save) in their own visually distinct group; never group
  a symbol next to a text item; minimize the number of groups.
- Use a large title that collapses on scroll to keep people oriented. iOS 26
  adds an optional subtitle below the title.
- Give every window or view a useful, concise title (under ~15 characters) that
  is not the app name.
- Consider temporarily hiding toolbars for a distraction-free mode.
- iPadOS/macOS: consider letting people customize the toolbar.

## Sheets, modality and presentation

**Modality** — present modally only when there is a clear benefit:

- Keep modal tasks simple, short and streamlined.
- Never build an app inside a modal: avoid a deep view hierarchy within one.
- Always give an obvious dismissal that follows platform convention.
- Confirm before a dismissal that would lose data.
- Make the modal's task immediately identifiable.
- Dismiss one modal view before presenting another.
- Use a full-screen modal style for in-depth content or a complex task.
- Pair the presentation with a dimming layer for an interrupting task; omit
  dimming for a parallel task.

**Sheets**:

- One sheet at a time from the main interface.
- If there is a Done button, always pair it with Cancel.
- Support swipe-to-dismiss; include a grabber on anything resizable.
- On iPhone consider the medium detent for progressive disclosure.
- On iPad prefer page or form sheet styles.
- For complex or prolonged flows, consider an alternative to a sheet.
- Use a nonmodal presentation for supplementary items that affect the parent.

**Alerts** — the most interruptive control, so the bar is highest:

- Use them sparingly, and never merely to inform, never at launch, and never for
  common undoable actions even when destructive.
- Title: clear and succinct, describing the situation. Add informative text only
  if it adds value. Never explain the buttons.
- Buttons: one or two words describing the result. Avoid "OK" unless the alert
  is purely informational. Put the most likely choice on the trailing side.
- Use the destructive style for an action people did not deliberately choose,
  and always include Cancel alongside a destructive action.
- Include a text field only when input is needed to resolve the situation.
- Avoid alerts that scroll; use the caution symbol sparingly.

**Action sheets** — for choices related to an action the person deliberately
took (confirming a cancel, choosing among ways to proceed):

- Short single-line title; a message only when necessary.
- At most about four buttons including Cancel; never let one scroll.
- Make destructive choices visually prominent, with Cancel clearly separated.
- Under the current design system an action sheet springs from the control that
  invoked it.

**Popovers** — a small amount of information or functionality, pointing at its
source:

- One at a time; nothing except an alert on top of one.
- Position so the arrow points at the element that revealed it; keep it only as
  big as its contents.
- A Close button only when it adds confirmation or guidance; always save work
  when a nonmodal popover closes.
- Never use one for a warning; avoid them in compact environments.

**Menus and context menus**:

- Label items so they clearly describe the action; use title-style
  capitalization; drop articles to save space.
- Put important and frequent items first; group logically related commands;
  separators for grouping.
- Append an ellipsis when the action needs more information before it completes.
- Dim unavailable items in regular menus; **hide** unavailable items in context
  menus.
- Use submenus sparingly, one level deep in context menus; prefer a submenu to
  indentation.
- Use a changeable label for a toggled state, or a checkmark for an attribute in
  effect; include a verb if the label is ambiguous.
- Keep every context-menu action available in the main interface too, and support
  context menus consistently throughout the app.
- Keyboard shortcuts belong in main menus, not context menus.
- Provide either a context menu or an edit menu for an item, not both.
- Warn about destructive context-menu items on iOS, iPadOS and visionOS.

## Buttons and actions

- Three dimensions define a button: **style** (size, color, shape), **content**
  (symbol, label, or both) and **role** (semantic meaning).
- Give buttons room — spacing is what makes them distinguishable and comfortable
  to hit.
- **Always include a press state** on a custom button; without one the button
  feels unresponsive.
- Use a prominent style for the most likely action in a view, and distinguish
  the preferred choice by **style, not size**.
- Roles: Normal, Primary (the default choice), Cancel, Destructive. Never give a
  destructive action the primary role, even when it is the likely choice.
- Make each button's purpose unambiguous; associate familiar actions with
  familiar symbols (`square.and.arrow.up` for share) and use text when a few
  words communicate better than an icon.
- Show an activity indicator in the button for actions that do not complete
  instantly.
- Avoid label colors close to a colorful content layer behind them.
- **Pop-up button** — a flat list of mutually exclusive options or states, with
  a useful default and a way to predict the options without opening it.
- **Pull-down button** — commands related to the button's own action. Never put
  all of a view's actions in one; a **More** pull-down holds items that do not
  need prominent placement. Mark destructive items and confirm intent.

## Lists, tables and collections

- Prefer a list or table for text; a collection for visual content.
- Keep row text succinct to minimize truncation; preserve readability when the
  table is narrow.
- Give feedback on selection, matching whether selection navigates or toggles.
- Allow editing and reordering where it makes sense — people appreciate
  reordering even without add/remove.
- Use descriptive column headings with title-style capitalization.
- Use an info/detail-disclosure button only to reveal more about a row.
- Do not add an index to a table whose rows have trailing controls.
- Collections: prefer standard row or grid layouts, make items easy to choose,
  animate insert/delete/reorder, and be careful with dynamic layout changes.

## Other standard controls

- **Segmented control** — closely related choices affecting one object, state or
  view. Keep segment types consistent (all text or all images), limit the
  number, keep sizes consistent.
- **Toggle / switch** — two opposing values. Use the switch style only in a list
  row; outside a list use a button that behaves like a toggle. Identify what it
  affects and make its states obviously different.
- **Slider** — for a continuous range; use familiar directions; pair with a text
  field and stepper when precision matters. Never use a slider for audio volume.
- **Stepper** — make the affected value obvious; pair with a text field when
  large changes are likely.
- **Picker** — medium-to-long lists of predictable, logically ordered values.
  Never switch views to show a picker; use the compact style when space is
  tight; reduce minute granularity in date pickers where appropriate.
- **Text field** — for small amounts of information. Show a hint, use secure
  fields for private data, never prepopulate a password, size the field to the
  expected content, make tab order sensible, validate when it makes sense.
- **Virtual keyboard** — choose the type that matches the content and customize
  the Return key when it clarifies the flow.
- **Labels** — non-editable text; prefer system fonts and system label colors
  for relative importance; make useful label text selectable.
- **Boxes / disclosure controls** — keep a box small relative to its container
  with an optional short title; a disclosure control hides detail until relevant
  and sits next to the content it reveals, one per view.
- **Page control** — ordered pages only, centered at the bottom, around ten dots
  maximum, simple indicator images, no custom colors, no animation during
  scrubbing.
- **Progress indicators** — prefer determinate and be accurate; keep them
  moving; switch indeterminate to determinate when possible; never switch
  between circular and bar styles mid-task; keep placement consistent.
- **Gauges / rating indicators** — label the current value and both endpoints;
  make ratings easy to change; keep a custom symbol's meaning obvious.
