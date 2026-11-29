# Liquid Glass and the functional layer

Sources: HIG `materials`, `color`, `layout`; WWDC25 sessions 219 ("Meet Liquid
Glass"), 356 ("Get to know the new design system"), 284/323 (UIKit/SwiftUI
adoption). Apple-platform only — do not reproduce this material on Android or
the web.

## The two-layer model

The interface splits into a **content layer** and a **functional layer** of
controls and navigation that floats above it. Liquid Glass belongs to the
functional layer. It defines itself by *lensing* — dynamically bending, shaping
and concentrating light in real time rather than scattering it — so controls
read as lightweight and transparent while staying distinguishable, and content
shows through from beneath.

Behavioral consequences to design around:

- Glass objects **materialize** in and out by modulating lensing, rather than
  fading.
- On interaction the material **illuminates from within**, starting under the
  finger and spreading onto nearby glass elements; it flexes with a gel-like
  give.
- Between app states, glass **morphs** between the controls of each context, so
  the functional layer reads as one continuous floating plane.
- A menu opened from a glass button **pops open in place**, keeping the
  relationship between button and content obvious.
- Larger glass (menus, sidebars) simulates a thicker material: deeper shadows,
  stronger lensing, softer light scattering.
- Shadow opacity adapts to what is behind — stronger over text, lighter over a
  solid light background.
- A window that loses focus on Mac or iPad recedes visually.

## Rules

- **Never in the content layer.** Making content-layer elements glass competes
  with the controls and muddies hierarchy.
- **Never glass on glass.** Stacking the material reads as clutter. For elements
  sitting on glass, use fills, transparency and vibrancy so they feel like a
  thin overlay that is part of the material.
- **Use it sparingly.** Standard system components adopt it automatically; that
  is usually all an app needs.
- **Apply the material to the control, not its inner views.**
- **Avoid content/glass intersections in steady states** — on first launch,
  reposition or scale content to keep separation.

## Variants: Regular and Clear

Never mix them.

**Regular** is the default and the one to use nearly always: all adaptive
effects, legible over any content, at any size, with anything on top.

**Clear** has no adaptive behavior and is permanently more transparent. It needs
a dimming layer under it for symbols and labels to stay legible. Use it only
when all three conditions hold:

1. the element sits over media-rich content,
2. the content layer can absorb a dimming layer, and
3. the content placed on the glass is bold and bright.

Small glass elements may use localized dimming so surrounding content keeps its
vibrancy.

## Legibility

- Small elements (bars) continuously adapt and flip between light and dark
  based on what is behind them; symbols and glyphs on them flip to match.
- Large elements (menus, sidebars) adapt but do not flip — the transition would
  be distracting over that area.
- Everything placed on Regular glass gets this treatment automatically.

## Tinting

- Tinting maps a chosen color to a range of tones against the brightness of the
  content underneath, like colored glass. It is compatible with every glass
  behavior.
- **Do not use solid fills** on glass — they go opaque and break the material's
  character.
- **Tint only primary elements and actions.** When everything is tinted nothing
  stands out. To bring color into an app, color the content layer instead.

## Scroll edge effects

- They maintain separation where content scrolls under floating UI; they are
  **not decorative** and must not be used where nothing floats.
- **Soft** is the default, especially on iOS: content dissolves into the
  background so titles stay clear. Over dark content the effect dims instead.
- **Hard** applies uniformly across a toolbar plus a pinned accessory view (for
  example column headers) when extra separation is needed.
- One effect per scroll view; never mix or stack styles. Each pane of a split
  view can have its own.

## Shape and concentricity

Apple hardware has a consistent bezel, and the UI now echoes it. Radii and
margins align around a shared center so shapes nest comfortably; views are
mathematically centered where that reads correctly and subtly offset where it
does not.

Three shape types build concentric layouts:

- **Fixed** — constant corner radius.
- **Capsule** — radius is half the container height. Naturally concentric;
  used across sliders, switches, bars, buttons and grouped table corners.
  Great for touch-friendly layouts; on dense desktop layouts reserve it for
  standout actions.
- **Concentric** — radius calculated by subtracting padding from the parent.

Practical guidance:

- Watch for corners that look pinched or flared, especially artwork nested in a
  card: the inner shape probably needs to be concentric.
- Near device edges, use a capsule with extra margin on phone layouts; on iPad
  and Mac use a concentric shape aligned to the window edge.
- For a component used both nested and standalone, use a concentric shape with a
  fallback radius.
- On macOS, Mini/Small/Medium controls keep rounded rectangles; Large uses
  capsules, and the new X-Large size uses glass for emphasis in spacious areas.

## Bars under the new design

- **Remove old customizations.** Extra backgrounds and borders added to give
  buttons weight are now unnecessary; emphasis comes from layout and grouping.
- Group bar items by function and frequency using the grouping API so they share
  a background and keep their spatial relationship.
- Never group a symbol with a text item — it reads as one button. Text buttons
  get their own container.
- A primary action (Done) stays separate and tinted: a blue checkmark on
  iOS/iPadOS, a prominent text button on macOS.
- A crowded bar is a signal to remove items or move secondary actions into a
  More menu.
- Sidebar and tab bar now form one navigational language that scales with the
  canvas. Sidebars are inset glass with content flowing behind; background
  extension effects let content fill the width while staying visually centered.
- iOS includes a dedicated Search tab at the bottom when content is not visible
  up front.
- Tab bar accessory views carry persistent features (media playback), never
  screen-specific actions like a checkout button.
- The floating iPhone tab bar can minimize on scroll to favor content.

## Relationships and focus

- An action sheet now springs from the control that invoked it, not from the
  bottom of the screen. Give controls their correct roles so the system can
  anchor presentations to their source.
- Pair glass with a **dimming layer** for modal tasks to center attention; omit
  dimming for parallel tasks so flow is not broken.
- As focus deepens (dragging a sheet up), glass recedes — more opaque, slightly
  larger.

## Accessibility modifiers

These apply automatically wherever the material is used:

- **Reduce Transparency** makes glass frostier and obscures more content.
- **Increase Contrast** makes elements predominantly black or white with a
  contrasting border.
- **Reduce Motion** lowers effect intensity and disables the elastic properties.

Check the design in all three, in both appearances, before shipping.
