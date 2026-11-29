# Color, Dark Mode and standard materials

Sources: HIG `color`, `dark-mode`, `materials`, `accessibility`; WWDC25 356,
WWDC20 10020 ("Make your app visually accessible").

## Best practices

- Never use the same color to mean two different things in one interface.
- Every color must work in light, dark and increased-contrast contexts.
- Test under varied lighting, and on devices with True Tone and wide-gamut
  displays.
- Account for artwork and translucency affecting adjacent colors.
- Prefer system color pickers where people choose colors, so they get a
  consistent experience and saved colors.

## Semantic system colors

- Use dynamic semantic colors (label, secondaryLabel, tertiaryLabel,
  quaternaryLabel, the system backgrounds, the accent color).
- **Never hard-code documented system color values** — published values are for
  design reference only and change between releases.
- **Never redefine a semantic color's meaning.**
- Prefer system background colors so base-to-elevated changes (popovers, modal
  sheets) happen automatically.
- The system color family was retuned for the current design language to improve
  hue differentiation across light, dark and increased contrast.

## Inclusive color

- Never rely on color alone to differentiate objects, show interactivity or
  communicate essential information. Pair it with text, shape, symbol, or
  position.
- Avoid combinations that are hard to perceive; insufficient contrast makes
  icons and text blend into the background.
- Consider cultural meaning — red signals danger in some cultures and good
  fortune in others.

## Contrast

| Text | Minimum |
| --- | --- |
| Up to 17 pt, any weight | 4.5:1 |
| 18 pt, any weight | 3:1 |
| Any size, bold | 3:1 |

These are WCAG AA values, which Accessibility Inspector uses. For custom
foreground/background pairs aim for 7:1, especially small text. If the default
palette cannot meet the minimum, it must at least meet it when Increase
Contrast is on. Check both appearances.

## Dark Mode

- **Do not offer an app-specific appearance setting.** It forces people to
  manage two settings to get one result. Follow the system, including its Auto
  behavior.
- A permanently dark interface is justified only in rare cases such as immersive
  media viewing.
- Test in Dark Mode with Increase Contrast and Reduce Transparency on, both
  separately and together — dark text on dark backgrounds is the usual casualty.
- Soften white backgrounds inside content images so they do not glow.
- Use the system label colors for text, and system views for text fields and
  text views so vibrancy is handled.
- Use SF Symbols where possible; they work in both appearances with dynamic
  tint. Where an icon needs it, ship separate light and dark artwork.

## Standard materials

Besides Liquid Glass, the platforms provide standard materials with blur and
vibrancy:

- Choose a material by its **semantic meaning and documented usage**, never by
  the color it appears to impart — system settings change its appearance.
- Put **vibrant system colors** on materials; they are tuned to stay legible
  regardless of what is behind.
- Consider contrast and visual separation when combining blur and vibrancy.
- macOS: decide deliberately where custom views get vibrancy, and pick a
  background blending mode (behind-window vs within-window) that suits the
  design.
- visionOS: prefer translucency to opaque color in windows; keep color sparing
  on glass, prefer color in bold text and large areas, and keep brightness
  balanced in fully immersive scenes.
- watchOS: use material layers in full-screen modal views to orient people.

## Color management

- Apply color profiles to images.
- Use wide color (Display P3) to enrich visuals on capable displays; P3 colors
  generally degrade gracefully to sRGB, but provide color-space-specific
  variants where it matters.

## Web and non-Apple mobile

Keep: semantic tokens rather than raw hex at call sites, a palette validated in
light and dark plus a high-contrast variant, the contrast table above, never
color-only signaling, and honoring `prefers-color-scheme`,
`prefers-contrast` and `forced-colors` instead of an in-app theme toggle as the
only mechanism.
