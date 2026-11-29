# Platforms

Source: HIG `getting-started` and the `designing-for-*` pages. Read the page for
any platform the project actually targets before designing for it.

## iOS (iPhone)

- Medium-size high-resolution display; held in one or both hands, orientation
  switching freely, viewed from one or two feet.
- Inputs: Multi-Touch gestures, virtual keyboards, voice, plus personal data,
  gyroscope/accelerometer and spatial interactions where relevant.
- Sessions swing between a minute of checking something and an hour of browsing
  or play; people switch apps constantly.
- Best practices: limit onscreen controls and keep secondary detail one
  interaction away; adapt to orientation, Dark Mode and Dynamic Type; put
  controls where the thumb reaches (middle and lower display) and support
  swipe-back and row swipes; with permission, use platform capabilities
  (payments, biometrics, location) instead of asking people to type.
- System features to integrate: widgets, Home Screen quick actions, Spotlight,
  Shortcuts, activity views.

## iPadOS

- Use the large display to elevate content and **minimize modality and
  full-screen interruptions**.
- Let viewing distance and input mode set content size and density.
- Support Multi-Touch, physical keyboard, trackpad and Apple Pencil, plus the
  pointer (see `gestures-and-input.md`).
- Adapt to orientation, multitasking modes, Dark Mode and Dynamic Type; windows
  resize fluidly, so handle compact, narrow and intermediate widths.
- Sidebar plus tab bar is the scaled form of the same navigation language;
  toolbar and tab bar can coexist.

## macOS

- Large displays mean more content in fewer nested levels with less modality.
- Windows: resizable, movable, hideable, with full-screen support.
- The menu bar holds every command; keyboard shortcuts enable keyboard-only work.
- Support high-precision pointer input, standard trackpad gestures, and larger
  hit targets on touch-capable Macs without redesigning controls.
- Allow personalization: customizable toolbars, remembered window configuration.
- Avoid critical controls at the very bottom edge of a window, and content behind
  the camera housing.
- Control shapes: Mini/Small/Medium keep rounded rectangles, Large uses capsules,
  X-Large uses glass for emphasis.

## watchOS

- Quick, glanceable, single-screen interactions that deliver the critical
  information and finish fast.
- Anticipate needs with on-device data; the app should work independently of its
  notifications and complications.
- No more than two or three controls side by side (three glyph buttons, or two
  text buttons).
- Prefer vertical scrolling for the Digital Crown; tab views render as pages.
- Avoid loading indicators; use material layers in full-screen modals to orient.
- Support autorotation for views people show to others.

## tvOS

- Fluid, familiar Siri Remote gestures; embrace the focus system, which
  highlights and expands items as people move among them.
- Edge-to-edge artwork, subtle fluid animation, engaging audio.
- Safe area: inset primary content 60 pt top and bottom, 80 pt at the sides, and
  pad focusable elements to allow for focus growth.
- Keep grid spacing consistent and partially hidden content symmetrical.
- Make sign-in easy and infrequent; handle shared and switched users.

## visionOS

- Use windows for contained, UI-centric experiences; choose the degree of
  immersion deliberately for distinctive moments.
- Prefer translucency to opaque color; keep color sparing, and prefer it in bold
  text and large areas.
- Prefer 2D text, keep it legible at any scale, maximize contrast with its
  container, and billboard text anchored in space.
- Support resizing; use 3D content in windows sparingly; put supplemental
  content in an adjacent window rather than an ornament.
- Leave enough space around controls for the hover effect.
- **Prioritize comfort** above all — see the motion and spatial-input sections.

## iPhone Duo

The dual-display foldable. The outer display is wider and shorter than a
standard iPhone; the inner display is larger.

- **Build the app to resize** — two displays, many poses, and Split View
  multitasking.
- **Keep a consistent experience across displays**: same functionality, same
  element state, so opening or closing the device continues rather than resets.
- Maintain functionality across poses even though controls may overflow and
  content may move or change size.
- Follow the system's vertical layout for toolbars, tab bars and navigation
  controls, because of the outer display's proportions.
- Account for the outer front-facing camera region, which expands into the
  Dynamic Island for Live Activities.
- Games: playable in every pose; locking to one orientation is allowed.

## Games

- Let people play as soon as installation completes; provide great defaults;
  teach through play; defer requests until the right time.
- Keep text legible and buttons easy to use on every platform; prefer
  resolution-independent textures.
- Integrate device features into the layout, adapt in-game menus to different
  aspect ratios, and design for full screen.
- Support each platform's default interaction method, support physical
  controllers while offering alternatives, and give iPhone and iPad players
  touch controls that suit a touchscreen.
- Prioritize perceivability; let players personalize; support haptics and Spatial
  Audio; integrate Game Center and cross-device continuation.
- Avoid stereotypes in stories and characters, and give players tools to
  represent themselves.
