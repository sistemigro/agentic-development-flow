# Gestures, interaction and input

Sources: HIG `gestures`, `pointing-devices`, `keyboards`, `focus-and-selection`,
`action-button`, `playing-haptics`, `accessibility`; WWDC18 803 ("Designing
Fluid Interfaces"), WWDC18 804 ("The Life of a Button"), WWDC21 10126
("Discoverable design"), WWDC21 10245 ("Design for spatial interaction"),
WWDC23 10073 ("Design for spatial input"), WWDC20 10640 ("Design for the
iPadOS pointer").

## Core gesture mechanics

### Tap

A tap has more design in it than it appears:

1. **Highlight immediately on touch-down** — this proves the control works and
   that the system saw the touch.
2. **Confirm only on touch-up.**
3. **Give the tap area an extra margin** beyond the visual control, so small
   finger movement during the touch does not cancel it.
4. **Let people change their mind**: dragging out of the area and lifting
   cancels; dragging back in re-highlights and still allows confirmation.

### Swipe and drag

1. The interaction starts at touch-down, but a swipe is not recognized until the
   touch has moved a threshold distance — **hysteresis, about 10 pt on iOS**.
   That is also the moment to decide the axis if the design needs one.
2. From then on, touch and content move as one. **Respect the relative grab
   point** — never jump the content so its center is under the finger.
3. Track position *and* velocity throughout. On release, use the **history** of
   the touch, not the final position, so momentum transfers into the content.

### One-to-one tracking

Content stays attached to the gesture. This is a core iOS principle, and people
notice the instant it breaks — which is exactly how scrolling communicates that
content has ended. It applies beyond touchscreens: tvOS remote manipulation was
designed around the same direct connection.

### Continuous feedback

The UI must respond *during* the gesture, not only at its end: the flashlight
button grows with touch pressure; the tvOS focus engine shows what is selected,
that selection is about to change, and in which direction. Practically, avoid
end-only recognizers (`UISwipeGestureRecognizer`) and use APIs that expose
position, velocity, pressure and touch size continuously.

### Arbitration between gestures

- Detect **all** candidate gestures from the start of the touch, then cancel the
  losers once intent is clear. Waiting for one to win before giving feedback
  forces a delay and the interface feels dead.
- Allow simultaneous recognition where it improves the experience.
- Be aware that adding double-tap **delays every single tap** in that view by
  roughly half a second. Avoid it unless the payoff is real.

### Projecting momentum

To decide where a flicked object lands, do not snap to the nearest endpoint —
that ignores momentum and forces people to drag most of the way. Instead compute
a **projected position** from the release velocity and the scroll deceleration
rate (`UIScrollView.DecelerationRate`), then pick the endpoint nearest that
projection. This reuses the intuition people already have from scrolling. The
same projection works for scale and rotation, not just position.

## Choosing and designing gestures

- Give people **more than one way** to do everything: voice, keyboard, pointer,
  assistive technology.
- Respond to standard gestures as people expect them to work everywhere. The
  standard set is tap, swipe, long press, pan, pinch, rotate.
- Handle gestures as responsively as possible; direct manipulation depends on
  immediate feedback.
- **Indicate when a gesture is unavailable**, or people conclude the app froze.
- Add custom gestures only when necessary — best for specialized tasks performed
  frequently — and make them easy to learn. If a gesture is new, mirror a
  real-world action (Scribble's scratch-out to delete).
- Custom gestures **supplement** standard ones; they never replace them.
- Never conflict with system gestures (screen-edge swipes, control surfaces).
- Watch for gestures with conflicting learned meanings — double-tap means "like"
  to social-media users and "zoom" to Photos and Maps users. If you use one,
  also expose the action visibly.
- macOS with a touch display: make hit regions bigger rather than redesigning
  controls, consider temporarily expandable variants for dense controls, and
  never make touch the only route to a feature.

## Making gestures discoverable

A gesture is invisible, so treat it as an **accelerator, never the only way**.
There must always be a legible primary control for the same action.

Techniques, in rough order of preference:

- **Visual cues** that travel: clipped content at an edge implies more below, a
  page indicator implies more pages, a grabber implies a draggable sheet.
- **Elevate interactive elements to their own plane** so they read as grabbable
  (the knob of a switch).
- **Align the discrete animation with the gesture.** Safari's tab close button
  slides the tab to the left, which teaches the left-swipe. Tapping a back
  chevron that animates downward teaches swipe-down-to-dismiss. Transitions must
  match the direction of the gesture that does the same thing.
- **Peek adjacent content** — showing slivers of the previous and next item
  teaches horizontal paging.
- **Contextual, interactive teaching** at the moment of use: a framing outline, a
  disabled shutter with a reason, a haptic at the right moment — not a tutorial
  up front.
- **Explanations** sparingly, and only for a gesture used repeatedly throughout
  the app. People will not remember an explanation of a gesture they use rarely.
- Let people learn by playing: build the prototype, fiddle with it, hand it to
  someone else and watch what they try.

Also from "Discoverable design": label icons whose meaning is ambiguous (a
camera icon could mean photo, document scan, or QR), and solve the blank-page
problem by seeding a search or creation screen with concrete examples of what
can be entered.

## Haptics

Use haptics to complement visual and auditory feedback — in harmony the three
read as one event.

- Use the system patterns **according to their documented meanings**; people
  learn them from the system.
- Be consistent: build a clear causal relationship between a haptic and the
  action that produced it.
- Prefer short haptics tied to discrete events in apps; long running haptics
  suit gameplay flows.
- Do not overuse them — a haptic that delights occasionally becomes tiresome at
  frequency.
- Make them **optional**, and make sure the app works without them.
- Remember they produce real physical force, which can affect a device on a
  surface, or a precision task.

The standard iOS families: **notification** (Success, Warning, Error),
**impact** (Light, Medium, Heavy, Rigid, Soft — used for collisions between UI
objects of different apparent weight), and **selection** (values changing).
watchOS adds Notification, Up, Down, Success, Failure, Retry, Start, Stop and
Click (a dial clicking at intervals).

## Pointer (iPadOS, macOS)

- Respond to mouse and trackpad gestures consistently with the system; never
  redefine systemwide trackpad gestures.
- Keep the experience consistent whether people use gestures, eyes, pointer or
  keyboard.
- Let the pointer reveal controls that auto-minimize or fade.
- Prefer system pointer appearances and content effects; use custom ones only
  where a custom element behaves like a standard one, and keep custom pointer
  shapes simple.
- Reserve scaling effects for elements that benefit, and consider shadow, scale
  and spacing together when defining hover effects.
- Avoid gratuitous pointer and content effects, and never put instructional text
  in a pointer.
- Add padding so hit regions are comfortable, and make bar-button hit regions
  contiguous.
- For hidden controls on a touch display: decide which genuinely need touch,
  reveal only what is relevant, keep the current selection when revealing, and
  make essential hidden controls reachable from a context menu.

## Keyboard

- Support **Full Keyboard Access** (iOS, iPadOS, macOS, visionOS).
- Respect standard shortcuts and do not repurpose them. Define custom shortcuts
  only for the most frequent app-specific commands.
- Use modifiers as people expect; list them in the order Control, Option, Shift,
  Command. Do not add Shift to reach the upper character of a two-character key.
- Do not build a new shortcut by adding a modifier to an unrelated command's
  shortcut.
- Let the system localize and mirror shortcuts; write descriptive shortcut
  titles since the shortcut UI shows a flat list.

## Focus and selection

- Rely on system focus effects; they are tuned per platform.
- Never move focus without the person's interaction.
- Use a focus ring for text and search fields, and a highlight in lists and
  collections.
- Make focus move through custom views in a sensible order, and set a focus
  group's primary item to reflect importance.
- In a full-screen experience, gestures should interact with content rather than
  move focus; avoid showing a pointer where people navigate a fixed set of items.
- tvOS: design for up to five focus states per focusable item.

## Action button, Digital Crown and other hardware input

- Support the Action button with a small set of the app's essential functions,
  each with a short label people will see in Settings.
- Let the system teach its use; let people act without leaving their context
  (Live Activities and similar).
- Prefer subsequent presses to advance a function rather than to stop it, and
  pause when the Action and side buttons are pressed together.

## Spatial and nearby interaction

From "Design for spatial interaction": these are the rules for interactions that
happen between devices and bodies in physical space.

- **Consider distance and ability.** Scale the design to the distance: be
  generous with the "facing" angle when far away and progressively stricter when
  close, and change the dominant feedback modality when the scale changes — at
  arm's length, haptics beat an arrow.
- **Provide continuous feedback** tied to physical motion, across sight, sound
  and touch; emphasize key moments (alignment, threshold crossings) with a
  distinct haptic and sound.
- **Support natural interruption and cancellation** — pulling the device away
  cancels, with no onscreen cancel button needed.
- **Embrace the physical action** so the interaction defers to the real task
  rather than an abstract list of options.
- Accommodate devices without the capability; degrade to what is available.

visionOS (`Design for spatial input`): support the standard gestures (look and
tap first), offer both indirect and direct interaction, never require specific
body movements or positions, prioritize comfort and test ergonomics, be careful
with multi-finger or two-handed custom gestures, do not require a specific hand,
keep the area around the hands free for system overlays, and avoid custom
gestures using the wrist-rolling motion the system reserves.

## Accessibility of interaction

- Controls at least 44x44 pt with ~12 pt (bezeled) or ~24 pt (unbezeled)
  spacing.
- Support simple gestures for common interactions and provide a non-gesture
  alternative for every core action.
- Support Voice Control, Siri and Shortcuts, VoiceOver, AssistiveTouch, Full
  Keyboard Access, Pointer Control and Switch Control.
- Do not require a gesture nobody with limited dexterity can perform.

## Web and non-Apple mobile

Transferable: tap highlight on press and commit on release, generous hit areas,
hysteresis before treating a drag as a drag, one-to-one tracking, continuous
feedback, parallel gesture detection, momentum projection, gesture-as-
accelerator with a visible primary control, and transitions that match gesture
direction. Use the host platform's standard gestures — do not import iOS edge
swipes into an Android app or a web page.
