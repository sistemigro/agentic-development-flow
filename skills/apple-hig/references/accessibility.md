# Accessibility

Sources: HIG `accessibility`, `inclusion`, `dark-mode`, `motion`; WWDC25 316
("Principles of inclusive app design"), WWDC20 10020 ("Make your app visually
accessible"), WWDC21 10275/10304 (inclusive design).

Three properties define an accessible interface: it is **intuitive** (familiar,
consistent interactions), **perceivable** (never relies on a single sense or
channel), and **adaptable** (respects system accessibility settings and
personalization). Treat these as part of the definition of done, not a pass at
the end.

## Vision

- **Support larger text.** Dynamic Type through AX5; verify layout and legibility
  at every size (see `typography.md`).
- Use the platform's recommended defaults and minimums for custom type sizes;
  go larger than recommended for thin custom fonts.
- **Meet the contrast minimums**: 4.5:1 up to 17 pt, 3:1 at 18 pt or any bold
  weight; 7:1 is the target for custom color pairs, especially small text. If the
  default palette cannot meet them, it must at least do so under Increase
  Contrast. Check both appearances.
- **Prefer system colors** — they have accessible variants that adapt
  automatically to Increase Contrast and appearance changes.
- **Never convey information with color alone.**
- **Describe the interface for VoiceOver**: meaningful labels for every control
  and image, including custom SF Symbols; correct reading order; state and value
  exposed, not just the name.
- Honor Reduce Transparency and Reduce Motion (see `motion.md` and
  `liquid-glass.md`).

## Hearing

- Provide text equivalents for audio: **captions** (textual equivalent of
  audible information), **subtitles** (onscreen dialogue in the viewer's
  language), **audio descriptions** (spoken narration of visual-only
  information) and **transcripts** (complete textual description).
- Pair audio cues with matching **haptics** for people who cannot hear them.
- Pair audio cues with **visual** cues too — especially in games and spatial
  apps where the event may be offscreen.

## Mobility

- Controls at **44x44 pt** (iOS/iPadOS/watchOS; macOS 28, tvOS 66, visionOS 60),
  never below the platform minimum.
- **Spacing matters as much as size**: about 12 pt of padding around bezeled
  elements, 24 pt around unbezeled ones.
- Support simple gestures for common interactions, and provide an alternative to
  every gesture — core functionality must be reachable through more than one
  physical interaction.
- Support Voice Control, Siri and Shortcuts for voice-only operation.
- Support VoiceOver, AssistiveTouch, Full Keyboard Access, Pointer Control and
  Switch Control.

## Speech and keyboard-only use

- Full Keyboard Access: everything navigable and actionable from the keyboard.
- Support Switch Control, which drives the interface through external hardware,
  game controllers or sounds.

## Cognitive

- Keep actions simple, consistent and memorable.
- **Minimize time-boxed UI** — anything that auto-dismisses on a timer penalizes
  people who read slowly or use assistive technology.
- Let people control audio and video playback; never autoplay without controls.
- Let people opt out of flashing lights in media.
- Be cautious with fast or blinking animation: distraction, dizziness, and in
  some cases seizures.
- Consider difficulty accommodations in games.
- Optimize for **Assistive Access**, the streamlined iOS/iPadOS mode for people
  with cognitive disabilities.

## Inclusion

- Consider the tone of copy from perspectives other than your own; be careful
  with humor, and replace colloquialisms with plain language.
- Pay attention to how you refer to people; take a people-first approach when
  writing about disability.
- Define specialized or technical terms.
- Avoid imagery and language that exclude people with disabilities.
- Prioritize simplicity and perceivability over decoration.

## visionOS specifics

Support Pointer Control (hand and head), Zoom, and above all prioritize
comfort — immersive interfaces carry a much higher risk of motion sickness and
visual or ergonomic discomfort.

## How to verify

A design is not verified by inspection alone. Check:

1. Largest accessibility text size (AX5) on the smallest supported device.
2. Both appearances, plus Increase Contrast, Reduce Transparency and Reduce
   Motion — individually and in combination.
3. VoiceOver pass through each changed flow: every control reachable, named, and
   its state announced.
4. Keyboard-only pass, and Switch Control if the platform supports it.
5. Measured contrast values for any custom color pair, not estimated.
6. Measured control sizes and spacing for custom controls.

On the web the equivalents are the OS/browser text size and zoom, forced-colors
mode, `prefers-reduced-motion`, `prefers-contrast`, a screen-reader pass, and a
keyboard-only pass including focus visibility and order.
