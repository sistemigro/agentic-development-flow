# Typography

Sources: HIG `typography`, `accessibility`; WWDC20 10175 ("The details of UI
typography"), WWDC25 356.

## Legibility

- Use sizes most people can read easily at arm's length and in poor conditions.
- Avoid light weights for interface text: prefer Regular, Medium, Semibold,
  Bold, and avoid Ultralight, Thin, Light. With a thin custom font, go larger
  than the recommended size.
- Test legibility in context — on device, in sunlight, and for games on every
  platform the game ships to.

## Hierarchy

- Adjust weight, size and color to emphasize what matters, and keep the relative
  hierarchy intact when people change text size.
- Minimize the number of typefaces. Mixing many obscures hierarchy and reads as
  inconsistent.
- Prioritize: not all content is equally important when space gets tight at
  large text sizes.
- Under the current design system, typography is bolder and left-aligned in
  moments like alerts and onboarding.

## System fonts

- **San Francisco (SF)** — sans serif family: SF Pro, SF Compact, SF Mono, plus
  SF Arabic, SF Armenian, SF Georgian, SF Hebrew.
- **New York (NY)** — serif family designed to work alone or alongside SF.
- Prefer the built-in text styles; they give consistent hierarchy and free
  Dynamic Type support. Modify them with symbolic traits when needed.
- In mockups, adjust tracking to match the system — a running app adjusts
  tracking per point size automatically.

## iOS/iPadOS text styles at the default size (Large)

| Style | Weight | Size | Leading | Emphasized |
| --- | --- | --- | --- | --- |
| Large Title | Regular | 34 | 41 | Bold |
| Title 1 | Regular | 28 | 34 | Bold |
| Title 2 | Regular | 22 | 28 | Bold |
| Title 3 | Regular | 20 | 25 | Semibold |
| Headline | Semibold | 17 | 22 | Semibold |
| Body | Regular | 17 | 22 | Semibold |
| Callout | Regular | 16 | 21 | Semibold |
| Subhead | Regular | 15 | 20 | Semibold |
| Footnote | Regular | 13 | 18 | Semibold |
| Caption 1 | Regular | 12 | 16 | Semibold |
| Caption 2 | Regular | 11 | 13 | Semibold |

At the smallest standard size (xSmall) Body is 14/19. The standard range runs
xSmall → xxxLarge, then five accessibility sizes.

**AX1** — Large Title 44/52, Title 1 38/46, Title 2 34/41, Title 3 31/38,
Headline 28/34, Body 28/34, Callout 26/32, Subhead 25/31, Footnote 23/29,
Caption 1 22/28, Caption 2 20/25.

**AX5** — Large Title 60/70, Title 1 58/68, Title 2 56/66, Title 3 55/65,
Headline 53/62, Body 53/62, Callout 51/60, Subhead 49/58, Footnote 44/52,
Caption 1 43/51, Caption 2 40/48.

AX2–AX4 interpolate between these; fetch `typography.md` for the exact tables,
along with the macOS, tvOS and watchOS style tables and all tracking values.

## Supporting Dynamic Type

Body at AX5 is 53 pt — more than triple the default. Design for that, not
around it.

- Verify the layout scales and stays legible at every size.
- Increase meaningful interface icons along with font size.
- Keep truncation minimal: aim to show as much useful text at the largest
  accessibility size as at the largest standard size.
- Adjust layout at large sizes: inline items (glyphs, timestamps) and container
  edges crowd text in horizontally constrained contexts, causing truncation or
  overlap. Stacking instead of inlining is usually the fix.
- Maintain a consistent information hierarchy at every size — primary elements
  stay near the top of the view so people do not lose them.

## Custom fonts

- Make sure they are legible at the distances and conditions the app is used in.
- Implement accessibility features explicitly: custom fonts do not get Dynamic
  Type or Bold Text support for free the way system fonts do.
- A custom font is a legitimate brand expression (HIG `branding`) as long as it
  defers to content and keeps the floors above.

## Web and non-Apple mobile

Map the scale to the platform's own type system, but keep: a limited number of
typefaces, no light weights for UI text, a documented scale rather than ad-hoc
sizes, support for the OS text-size setting (`Dynamic Type` on iOS, font scale
on Android, `rem`-based sizing that honors browser zoom and user font size on
the web), and layouts verified at roughly 300% text scale.
