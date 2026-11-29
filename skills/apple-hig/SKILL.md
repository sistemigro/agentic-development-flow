---
name: apple-hig
description: House interface baseline from Apple's Human Interface Guidelines and the WWDC design talks, for mobile and web. Covers the eight design principles, Liquid Glass and the functional layer, concentric shapes, safe areas and size classes, Dynamic Type and the system text styles, semantic color, the 44x44pt control floor and contrast minimums, navigation and component rules, launching/onboarding/loading/feedback patterns, fluid-interface motion (springs by duration and bounce, interruption, projection), gesture mechanics (hysteresis, one-to-one tracking, continuous feedback, parallel recognition), haptics, accessibility and interface writing. Use when designing or building any app, screen, flow or component, when choosing navigation structure, type or color scales, when tuning animation or gestures, and when auditing an existing UI to bring it in line with the guidelines. Normative on Apple platforms; elsewhere apply the principles and measurable floors and keep the host platform's conventions.
---

# Apple Human Interface Guidelines

Apple's HIG plus the WWDC design talks are the house baseline for interface
decisions. Use them as the default when nothing else settles a question — not
as a style to impose on a brief that says otherwise.

**Precedence:** the user's brief and settled decisions → the project's existing
design system and conventions → this skill. Pair it with `frontend-design` for
visual direction, `design-anti-patterns` as the list of defaults to avoid, and
`nextjs-ssr` for web stack choices.

**Platform reach.** On Apple platforms these rules are normative. On Android,
Material-based, or web UI, apply the principles, the measurable floors, and the
motion/gesture mechanics — but never transplant Apple chrome: Liquid Glass, SF
Symbols, iOS bar layouts, and platform-reserved gestures belong to Apple
platforms, and copying them elsewhere breaks the host conventions people rely
on. Where a platform has its own equivalent rule, the host platform wins.

## Pick a mode

**New design.** Settle purpose and the one job each screen does, then work
outward: structure (navigation model) → layout (safe areas, hierarchy,
reachability) → type and color scales → components → motion and gestures →
accessibility pass → writing pass. Read `references/design-principles.md`
first, then the references for the layers you are deciding.

**Retrofit an existing design.** Do not restyle first. Run the audit in
`references/retrofit.md`: inventory what exists, measure it against the floors
below, group findings by severity, and propose a migration order where each
step ships on its own. Legibility, control size, contrast, Dynamic Type and
safe-area failures come before any visual refresh; adopting a new material
comes last. Report findings with file/screen, the rule, the measured value and
the smallest fix.

## Floors — do not ship below these without a stated reason

iOS/iPadOS values:

| What | Value |
| --- | --- |
| Control size | 44x44 pt default, 28x28 pt absolute minimum |
| Spacing between controls | ~12 pt around bezeled elements, ~24 pt around unbezeled |
| Contrast, text up to 17 pt | 4.5:1 |
| Contrast, text 18 pt or any bold | 3:1 |
| Custom foreground/background | strive for 7:1, especially small text |
| Body text style (default size) | 17 pt / 22 pt leading |
| Smallest default style (Caption 2) | 11 pt / 13 pt leading |
| Largest default style (Large Title) | 34 pt / 41 pt leading |
| Swipe recognition distance (hysteresis) | ~10 pt |
| Spring bounce for UI elements | 0 by default; above ~0.4 reads as exaggerated |

Other platforms' control sizes: macOS 28x28 pt, tvOS 66x66 pt, visionOS
60x60 pt, watchOS 44x44 pt. Avoid Ultralight, Thin and Light weights for
interface text; prefer Regular, Medium, Semibold, Bold.

## The ten rules that catch most problems

1. Respect safe areas — hardware and system UI (Dynamic Island, status bar,
   tab bar, toolbar) must never cover content or controls.
2. Decide layout from size classes, not device type or orientation.
3. Keep Liquid Glass in the functional layer only, never in content, and never
   glass on glass.
4. Use the built-in text styles and support Dynamic Type through AX5.
5. Use dynamic semantic system colors; never hard-code documented system values
   and never redefine their meaning.
6. Never rely on color alone to convey state, interactivity or meaning.
7. Respond instantly: highlight on touch-down, confirm on touch-up, track
   one-to-one, and let people interrupt or redirect anything in flight.
8. Tab bars navigate; toolbars act. Never put actions in a tab bar.
9. Modality needs a clear benefit, an obvious dismissal, and confirmation
   before a dismissal that loses data.
10. Make motion optional (Reduce Motion), haptics optional, and every gesture
    reachable another way.

## References

Load the file for the layer you are working on. Each is self-contained.

| File | Use it for |
| --- | --- |
| `references/design-principles.md` | The eight principles and how to apply them to a decision |
| `references/liquid-glass.md` | The current material and functional layer, variants, tinting, scroll edge effects, concentric shapes |
| `references/layout.md` | Safe areas, size classes, hierarchy, adaptivity, reachability, grids |
| `references/typography.md` | Text styles, full Dynamic Type tables, custom fonts, tracking |
| `references/color.md` | Semantic colors, Dark Mode, contrast, standard materials, wide color |
| `references/motion.md` | Fluid-interface principles, springs, transitions, interruption, projection, Reduce Motion |
| `references/gestures-and-input.md` | Tap/swipe mechanics, gesture arbitration, discoverability, pointer, keyboard, haptics, Action button, spatial input |
| `references/navigation-and-components.md` | Tab bars, toolbars, sidebars, sheets, alerts, menus, buttons, every standard control |
| `references/patterns.md` | Launching, onboarding, loading, feedback, search, data entry, settings, undo, drag and drop, widgets, notifications |
| `references/accessibility.md` | Vision, hearing, mobility, cognitive requirements and how to verify them |
| `references/writing.md` | Voice and tone, labels, errors, empty states, inclusive language, RTL |
| `references/platforms.md` | What each Apple platform expects, including iPhone Duo and games |
| `references/retrofit.md` | The audit and migration workflow for an existing design |
| `references/sources.md` | Canonical URLs, how to fetch any HIG page as Markdown, WWDC talk index |

## Verify before you quote a spec

Apple serves every HIG page as authoritative Markdown at
`https://developer.apple.com/design/human-interface-guidelines/<page>.md`, and
every WWDC session page carries its transcript. Specs, component inventories
and material behavior change yearly — fetch the page before stating a figure in
client-facing work or a review finding. `references/sources.md` has the index
and the fetch recipe. Current as of the June 8, 2026 HIG update: design
principles were reintroduced, there is no separate navigation-bars page
(navigation bar guidance lives under Toolbars), and `designing-for-iphone-duo`
is a platform page.
