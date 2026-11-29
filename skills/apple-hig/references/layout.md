# Layout and structure

Sources: HIG `layout`, `designing-for-ios`, `designing-for-ipados`,
`scroll-views`, `split-views`; WWDC25 356, WWDC21 10126 ("Discoverable design").

## Visual hierarchy

- Order content by importance in reading order — top to bottom, leading to
  trailing. The most important items go near the top and leading side.
- Align elements so they can be scanned; use indentation to express hierarchy.
- Group related items with negative space, container shapes or separators.
- Use progressive disclosure rather than exposing every choice at once.
- Differentiate controls from content — on Apple platforms that is the
  functional layer (see `liquid-glass.md`); elsewhere use the host platform's
  elevation or container conventions.

## Prioritizing what is visible

From "Discoverable design": not all pixels are equal, and not all features are
equal.

1. Write down every feature, then order it by importance from the user's
   perspective.
2. The essential features go where they are immediately visible and reachable —
   on iOS, the tab bar. Non-essential features may take a tap or two.
3. A hamburger menu hides everything behind three lines that communicate
   nothing; a tab bar shows the top-level map of the app. Prefer the tab bar.
4. Too many tabs is the opposite failure: it shrinks each tap target and
   increases complexity. Cram nothing in to avoid a decision.
5. Align ergonomics with frequency: frequent actions low and central, less
   frequent ones (search, profile) at the top.

## Safe areas and guides

- A **safe area** is the region not covered by hardware features or system UI.
  Respecting it is what keeps the Dynamic Island, status bar, tab bar and
  toolbars from obstructing content and controls.
- **Layout guides** provide standard margins and readable text width; use the
  system ones before inventing custom insets.
- On macOS avoid placing controls or critical information at the very bottom of
  a window (people drag windows partly offscreen) and avoid content behind the
  camera housing.
- On tvOS inset primary content 60 pt from top and bottom, 80 pt from the sides.

## Adaptability

- **Size classes, not device type or orientation.** Consider every combination
  in both aspect ratios. Keep functionality identical as size classes change,
  and keep layout changes recognizable.
- Be ready for text-size changes: Dynamic Type is a system-level setting, not an
  app feature (see `typography.md`).
- Preview on multiple devices, size classes, localizations and text sizes.
  Testing the largest and smallest layouts first finds most breakage.
- Scale background artwork when the display context changes so it is not
  cropped, letterboxed or pillarboxed.
- Preserve context as layout adapts: keep content and controls in predictable
  positions and use natural animation across the transition.

## Reachability and touch

- People hold a phone in one or both hands at a viewing distance of a foot or
  two, switching orientation freely. Controls in the middle and lower part of
  the display are easiest to reach.
- Support swipe-to-go-back and swipe actions in list rows.
- Make tap targets bigger rather than making controls visually bigger; for dense
  controls consider a temporarily expanded touch variant.
- Keep layout and control sizes stable when adding touch support to a
  pointer-first platform (macOS with a touch display): enlarge hit regions, not
  the visual design.
- Create contiguous hit regions for adjacent bar buttons — gaps between them
  produce dead zones that feel broken.
- Add padding around interactive elements: ~12 pt around bezeled elements,
  ~24 pt around unbezeled ones.

## Scroll views

- Support the system scrolling gestures and keyboard shortcuts; do not
  reimplement them.
- Make it apparent that content is scrollable — clip content at the edge so
  something is visibly cut off. Scroll indicators are not always visible.
- Never nest scroll views of the same orientation.
- Set sensible zoom minimum and maximum values.
- Scroll automatically only to help people find their place, never to take over.
- Prefer vertical scrolling on watchOS; use tab views for paged content.

## Splits, sidebars and multiple panes

- Prefer a split view in a regular, not compact, environment; account for
  narrow, compact and intermediate widths since iPad windows resize fluidly.
- Persistently highlight the current selection in each pane that leads to the
  detail view, and show the most relevant detail view at launch.
- Set reasonable minimum and maximum pane sizes; let people hide a pane when
  there is an editing area, and give more than one way to reveal it.
- Show no more than two levels of hierarchy in a sidebar; group deeper content
  with disclosure controls and label each group succinctly.
- One title above a split view describes the whole; prefer the thin (1 pt)
  divider.
- Let people drag and drop between panes.

## Grids

- Use consistent spacing — inconsistent spacing stops reading as a grid and
  becomes hard to scan.
- Add extra vertical space above titled rows so titles are not crowded.
- Keep partially hidden offscreen content symmetrical on both sides so attention
  stays on what is fully visible.

## Web and non-Apple mobile

The transferable rules are: reading-order hierarchy, grouping, progressive
disclosure, size-class thinking (breakpoints chosen by available space, not by
device), safe-area insets (notches, home indicators, browser chrome), touch
target floors with spacing, and testing at the largest accessibility text size.
Keep the host platform's own navigation placement conventions.
