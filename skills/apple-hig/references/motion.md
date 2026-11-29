# Motion and animation

Sources: HIG `motion`, `materials`, `accessibility`; WWDC18 803 ("Designing
Fluid Interfaces"), WWDC23 10158 ("Animate with springs"), WWDC24 10145
("Enhance your UI animations and transitions"), WWDC25 219, WWDC23 10078
("Design considerations for vision and motion").

The governing idea from Designing Fluid Interfaces: an interface feels fluid
when it behaves like an extension of the person's mind and body. People are
fluid; the interface has to respond to that. Everything below follows from it.

## The eight fluid-interface principles

**1. Response.** Latency breaks the illusion immediately. Hunt delays
everywhere — taps, presses, swipes, every interaction — and watch for timers
creeping in during development. Frame rate alone is not responsiveness.

**2. Allow constant redirection and interruption.** People redirect mid-action
and the interface must follow. Design gestures as one multi-axis space rather
than separate gestures, so thought and gesture happen in parallel instead of
think-then-act. Consequences:

- An animation in flight must be interruptible: launching an app and
  immediately throwing it back, or diverting into multitasking, has to work.
- Detect a change of motion from **acceleration**, not from a timer — the faster
  someone stops, the faster it should be detected.
- A redirectable gesture also aids discovery: new gestures are found along the
  path of known ones.

**3. Maintain spatial consistency through movement.** Things must leave and
enter along symmetric paths; each element has a consistent place in both states.
Pushing in from the trailing edge and popping back out the same way reinforces
the swipe-back gesture. Exiting somewhere else reads as "sent away" — only use
that when that is the meaning.

**4. Hint in the direction of the gesture.** Intermediate states should grow
from the initial state toward the final one, as Control Center modules expand
toward the finger before opening. This plays into people's prediction of what
comes next.

**5. Keep interactions lightweight but amplify their output.** Take a short,
airy input, build an inertial profile from everything known about it (position,
velocity, speed, force), and produce a magnified result. Scrolling is the
canonical case: without amplification, every swipe would be laborious.

**6. Rubberband at boundaries.** Softly indicate edges while continuing to
track. A hard stop is indistinguishable from a frozen app. The same applies to
handoff between two tracked things: hand off in smooth curves, never by one
stopping and the other starting.

**7. Design smooth frames of motion.** What matters is how much visual change
there is *between adjacent frames*, not just the frame rate. Too much change
strobes and the perception of motion breaks down. Higher frame rates allow
faster movement; motion blur and motion stretching encode more information per
frame (iOS stretches an app icon elastically as it opens and closes).

**8. Work with behavior, not animation.** Real objects have no animation curve
prescribed for them. Think of motion as a continuous conversation between the
person and the object, including its apparent mass — photos feel lighter than
whole apps, so they are given less mass.

## Seamless motion

A seamless position curve is unbroken with no sudden changes in direction, and
comes to an imperceptible stop — you cannot tell exactly when it ended. That
lack of a hard ending is what makes content feel always-ready: people can put a
finger down again mid-glide and keep going without waiting.

## Springs

Springs are the default animation in SwiftUI and the house default for UI
motion, because seamlessness is built into the behavior.

Model: the current value is pulled toward a target. Physically that is mass,
stiffness and damping — but design in the two perceptual parameters Apple has
standardized across its frameworks:

- **duration** — a predictable perceptual pace, not a wall-clock length.
- **bounce** — range −1.0 to 1.0. Above 0 is bouncy (overshoots); 0 is smooth
  with a gradual tail; below 0 is flattened (two exponentials, useful for
  modeling decaying velocity such as a scroll view).

How to tune:

1. Find a **duration** that gives the pacing you want.
2. Then choose **bounce** for character. 0 feels smooth and is the right general
   purpose default. ~0.15 is not yet bouncy but gives a brisker tail. ~0.3 is
   noticeably bouncy. Be cautious above ~0.4 — it reads as exaggerated for a UI
   element.
3. Keep it consistent with the app's character — serious or playful, relaxed or
   fast-paced.

When to add bounce at all: **when the gesture driving the motion has momentum**,
reward that momentum with a little overshoot. Music's Now Playing uses 100%
damping (no overshoot) for a tap, which has no momentum, and ~80% damping for a
swipe dismissal, which does. A tap-driven presentation that overshoots feels
wrong; a flick that stops dead feels broken.

Bounce can also be functional: the iPhone lock-screen flashlight button
responds to a light tap with a bounce, teaching that a firmer press is needed.

Also:

- **Settling duration ≠ duration.** A spring technically never stops; settling
  duration is when it is removed, and it is unpredictable. Never gate
  user-facing changes on it — use completion handlers that fire on the
  perceptual duration.
- **Velocity is preserved on retarget.** A spring interrupted by a new target
  carries its current velocity into the new animation, which is what makes
  interruptions feel natural. Do not cancel-and-restart animations.
- Spring presets based on system values are good starting points and can be
  tuned by adjusting duration or adding relative bounce.

## Transitions

- **Zoom transitions** (iOS 18+) preserve visual continuity by keeping the same
  element on screen across the transition. Use them where a large cell or
  preview expands into a detail view; the same API covers navigation pushes,
  sheets and full-screen covers.
- Zoom transitions are **continuously interactive**, so code must tolerate a new
  transition starting at any time. Do not branch on "is a transition running";
  just perform the navigation. Keep transition state minimal and reset it by
  the appear/disappear callbacks.
- In UIKit an interrupted push is never cancelled — it completes and converts
  into a pop, so the pushed view controller always runs its full appearance
  cycle.
- Capture stable identifiers (a model object) rather than views in transition
  closures, since source views get reused in collections.
- During a continuous gesture, use an interactive spring that retargets on each
  change event, then a final spring that inherits the accumulated velocity.
  Hand-computing initial velocity is no longer necessary.

## Motion restraint (HIG `motion`)

- Add motion purposefully; never for its own sake.
- Make motion **optional** and honor Reduce Motion. Liquid Glass automatically
  drops its elastic properties under Reduce Motion.
- Prefer realistic feedback motion that follows the gesture and expectations.
- Keep feedback animations brief and precise.
- Avoid animating interactions that happen very frequently — the system already
  provides subtle animation there.
- Let people cancel motion; never make them wait for an animation to finish.
- Use animated SF Symbols where they communicate something (see
  `gestures-and-input.md` for the animation presets).
- Games: keep a consistent frame rate per platform and let people trade visual
  effects for performance or battery.

## Comfort and safety

- Avoid fast-moving and blinking animation; excess causes distraction,
  dizziness, and can trigger seizures. Let people opt out of flashing content.
- visionOS and other immersive contexts: avoid motion at the edge of the field
  of view, be careful with large moving objects, prefer fades for relocating
  objects, avoid rotating the world, give a stationary frame of reference, and
  avoid sustained oscillation.

## Multi-sensory motion

Motion is perceived through more than position: light, color, texture, sound and
haptics all carry it. Combining dynamic motion with dynamic sound and haptics is
what turns a scroll into something that feels tactile. Keep the three in
concert — see the haptics section of `gestures-and-input.md`.

## Staying in character

Treat behaviors as a **family**. Scrolling to the top by tapping the status bar
uses a different mechanism than dragging, yet the page must feel like it moves
the same way. Consistency lets people transfer what they learn from one
interaction to the next.

## Web and non-Apple mobile

Spring parameterization by duration and bounce, interruption with velocity
preservation, projection of momentum, symmetric enter/exit paths, and "bounce
only when the gesture had momentum" all transfer directly. Honor
`prefers-reduced-motion` as the equivalent of Reduce Motion, and keep durations
short enough that the UI never blocks on an animation.
