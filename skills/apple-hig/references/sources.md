# Sources and how to fetch them

Specs, component inventories and material behavior change every year. Fetch the
page before stating a figure in client-facing work or a review finding.

## Fetching a HIG page as Markdown

Apple serves every Human Interface Guidelines page as authoritative Markdown:

```
https://developer.apple.com/design/human-interface-guidelines/<slug>.md
```

The index itself is `https://developer.apple.com/design/human-interface-guidelines.md`.
Plain `curl` works; the HTML version is JavaScript-rendered and returns only the
page title, so always use the `.md` form. Each page ends with a **change log**
giving the dates of recent revisions — check it when a detail matters.

Section indexes, each listing its pages: `getting-started`, `foundations`,
`patterns`, `components`, `inputs`, `technologies`. Component subsection
indexes: `content`, `layout-and-organization`, `menus-and-actions`,
`navigation-and-search`, `presentation`, `selection-and-input`, `status`,
`system-experiences`.

### Verified page slugs

**Fundamentals** — `design-principles`, `getting-started`, `designing-for-ios`,
`designing-for-ipados`, `designing-for-macos`, `designing-for-watchos`,
`designing-for-tvos`, `designing-for-visionos`, `designing-for-games`,
`designing-for-iphone-duo`.

**Foundations** — `accessibility`, `app-icons`, `branding`, `color`,
`dark-mode`, `icons`, `images`, `immersive-experiences`, `inclusion`, `layout`,
`materials`, `motion`, `privacy`, `right-to-left`, `sf-symbols`,
`spatial-layout`, `typography`, `writing`.

**Patterns** — `charting-data`, `collaboration-and-sharing`, `drag-and-drop`,
`entering-data`, `feedback`, `file-management`, `going-full-screen`,
`launching`, `loading`, `managing-accounts`, `managing-notifications`,
`modality`, `multitasking`, `offering-help`, `onboarding`, `playing-audio`,
`playing-haptics`, `playing-video`, `printing`, `ratings-and-reviews`,
`searching`, `settings`, `undo-and-redo`.

**Components** — `action-sheets`, `activity-views`, `alerts`, `boxes`,
`buttons`, `charts`, `collections`, `color-wells`, `combo-boxes`,
`context-menus`, `controls`, `digit-entry-views`, `disclosure-controls`,
`edit-menus`, `gauges`, `home-screen-quick-actions`, `image-views`, `labels`,
`lists-and-tables`, `live-activities`, `lockups`, `menus`, `notifications`,
`page-controls`, `panels`, `pickers`, `pop-up-buttons`, `popovers`,
`progress-indicators`, `pull-down-buttons`, `rating-indicators`,
`scroll-views`, `search-fields`, `segmented-controls`, `sheets`, `sidebars`,
`sliders`, `snippets`, `split-views`, `status-bars`, `steppers`, `tab-bars`,
`tab-views`, `text-fields`, `text-views`, `toggles`, `toolbars`,
`virtual-keyboards`, `web-views`, `widgets`, `windows`, `app-shortcuts`.

**Inputs** — `action-button`, `apple-pencil-and-scribble`, `camera-control`,
`digital-crown`, `focus-and-selection`, `game-controls`, `gestures`,
`keyboards`, `nearby-interactions`, `pointing-devices`.

There is **no** `navigation-bars` page in the current HIG — navigation bar
guidance lives in `toolbars`.

## Fetching a WWDC transcript

Session pages carry the full transcript in the HTML, in
`<span class="sentence">` elements:

```
https://developer.apple.com/videos/play/wwdc<year>/<id>/
```

The design catalog at `https://developer.apple.com/videos/design/` lists every
design session with its year and id, including Tech Talks and Meet with Apple
sessions.

## Talk index for this skill

**Principles and foundations**
- WWDC26 250 — Principles of great design
- WWDC25 359 — Design foundations from idea to interface
- WWDC18 801 — The Qualities of Great Design
- WWDC18 802 — Intentional Design
- WWDC17 802 — Essential Design Principles

**Motion and animation**
- WWDC18 803 — Designing Fluid Interfaces *(the canonical motion/gesture talk)*
- WWDC23 10158 — Animate with springs
- WWDC24 10145 — Enhance your UI animations and transitions
- WWDC23 10078 — Design considerations for vision and motion
- WWDC23 10257 / 10258 — Create animated symbols, Animate symbols in your app

**Gesture and interaction**
- WWDC18 804 — The Life of a Button
- WWDC21 10126 — Discoverable design
- WWDC21 10245 — Design for spatial interaction
- WWDC23 10073 — Design for spatial input
- WWDC20 10640 — Design for the iPadOS pointer
- WWDC20 10205 — Design with iOS pickers, menus and actions
- WWDC22 10001 — Explore navigation design for iOS
- WWDC24 10147 — Elevate your tab and sidebar experience in iPadOS
- WWDC26 292 — Design intuitive search experiences
- Tech Talks 111456 — Design for touch on Mac

**The current design system**
- WWDC25 219 — Meet Liquid Glass
- WWDC25 356 — Get to know the new design system
- WWDC25 323 / 284 — Build a SwiftUI app / UIKit app with the new design
- WWDC25 208 — Elevate the design of your iPad app
- WWDC26 251 — Communicate your brand identity on iOS
- WWDC25 220 / 361 — App icons and Icon Composer

**Haptics and sound**
- WWDC19 810 — Designing Audio-Haptic Experiences
- WWDC21 10278 — Practice audio haptic design

**Typography, writing, inclusion**
- WWDC20 10175 — The details of UI typography
- WWDC22 10037 — Writing for interfaces
- WWDC24 10140 — Add personality to your app through UX writing
- WWDC26 290 — Craft clear names for features and labels in your app
- WWDC25 316 — Principles of inclusive app design
- WWDC21 10275 / 10304 — The practice / process of inclusive design
- WWDC20 10020 — Make your app visually accessible

**iPhone Duo** (Tech Talks) — 111466 Design for iPhone Duo, 111463 Strike a pose
with adaptive layouts, 111461 Prepare your app, 111462 Raise the bar.

## Other Apple resources

- What's new in design: `https://developer.apple.com/design/whats-new/`
- Apple Design Resources (templates, fonts, Icon Composer):
  `https://developer.apple.com/design/resources/`
