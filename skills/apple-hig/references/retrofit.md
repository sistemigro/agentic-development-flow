# Retrofitting an existing design

Use this when the task is to bring an existing app or site in line with the
guidelines, rather than to design something new. The failure mode here is
restyling first: a visual refresh that leaves 32 pt tap targets, a layout that
breaks at AX3, and a tab bar full of actions has made the product worse while
looking newer.

## 1. Inventory before judging

Collect, for the screens in scope:

- the navigation model actually in use (tabs, pushes, modals, custom), and where
  it departs from the platform's;
- the type scale in use, and whether it derives from system text styles or from
  hard-coded sizes;
- the color definitions, and whether they are semantic tokens or raw values;
- control sizes and spacing for anything custom;
- every gesture, and whether each has a visible alternative;
- animation and transition definitions, and whether anything is interruptible;
- which system settings the UI already honors (appearance, Dynamic Type, Reduce
  Motion, Reduce Transparency, Increase Contrast).

Record what exists with file paths or screen names. An audit without locations
cannot be acted on.

## 2. Measure against the floors

Check the floors table in `SKILL.md` with actual measurements, not impressions:
control sizes, spacing, contrast ratios for every custom pair, text sizes at
default and at AX5, safe-area insets. For each failure note the measured value
next to the required one.

## 3. Group findings by severity

**Blockers** — people cannot use it: controls below the platform minimum, text
below the contrast minimum, content or controls occluded by system UI or
hardware, a flow unusable at large text sizes, a gesture with no alternative, a
control unreachable by VoiceOver or keyboard, autoplaying media without controls.

**Major** — the design fights the platform: actions in a tab bar, tabs that
hide or disable, modality with no obvious dismissal or no data-loss
confirmation, hard-coded system color values, an app-specific appearance toggle,
a hamburger menu as primary navigation, color as the only signal, alerts used
for information, a launch screen carrying branding or text, blocking loading
screens, permission requests at launch.

**Minor** — polish and consistency: inconsistent spacing or alignment, mixed
type scales, missing press states, animation that is not interruptible, pinched
or flared nested corners, non-concentric radii, uneven hit regions in bars,
truncation that could be avoided by stacking.

**Out of scope** — things you noticed that belong to the brief, not to the
guidelines. List them separately for the user to decide; never fold a redesign
into a compliance pass.

## 4. Propose a migration order

Each step must ship on its own and be verifiable:

1. **Correctness** — safe areas, control sizes and spacing, contrast, Dynamic
   Type support, gesture alternatives, VoiceOver and keyboard reachability.
2. **Semantics** — replace hard-coded colors with semantic tokens, hard-coded
   sizes with text styles, custom controls with standard components where they
   duplicate one. This is where most of the long-term cost disappears.
3. **Structure** — fix the navigation model: actions out of the tab bar,
   hierarchy depth, sidebar/tab-bar scaling, modality reduced to tasks that
   justify it.
4. **Interaction** — interruptible transitions, one-to-one tracking, continuous
   feedback, momentum projection, spring parameters by duration and bounce.
5. **Material and finish** — the new material, concentric shapes, scroll edge
   effects, tinting restraint, removal of old bar customizations (extra
   backgrounds and borders are now unnecessary).

Note for each step what could regress: layouts tuned to old fixed sizes,
screenshots and marketing assets, automated UI tests keyed to old labels or
coordinates, custom theming that assumed an in-app appearance toggle.

## 5. Report

For every finding give: screen or file, the rule and its source page, the
measured value versus the requirement, the smallest fix, and the severity. Do
not report a finding you have not reproduced, and do not state a spec you have
not checked against the live page (see `sources.md`).

## When the existing design is deliberately non-standard

A distinctive design is not a defect. If the brief or the existing design system
establishes something intentionally different, the guidelines still govern the
floors — contrast, control size, Dynamic Type, safe areas, gesture
alternatives, honoring system settings — while the visual language stays the
user's call. Say which findings are floors (not negotiable without a stated
reason) and which are platform conventions the user may choose to depart from.
