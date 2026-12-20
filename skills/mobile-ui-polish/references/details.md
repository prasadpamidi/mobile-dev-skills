# Details catalog

Match what you see to a row, read its why, and apply the fix with the project's own tokens.
Snippets target SwiftUI (iOS 17+) and Jetpack Compose; UIKit and Views have direct equivalents.

## Touch and feedback

| Symptom | Fix | Why |
| --- | --- | --- |
| Tap feels slow even though the action is fast | Show the pressed state on touch-down (a `ButtonStyle` reading `isPressed`; Compose `collectIsPressedAsState`) | Feedback that waits for finger-up reads as lag |
| Small icon buttons are hard to hit | iOS: `.frame(minWidth: 44, minHeight: 44).contentShape(.rect)`. Compose: `Modifier.minimumInteractiveComponentSize()` (48 dp) | The visible glyph can stay small; the target cannot |
| Double tap submits twice | Disable the control while the request runs, keep its size | Prevents duplicate orders and messages |
| Spinner flashes on fast responses | Show it after ~300 ms; once shown keep it ~500 ms | A 50 ms flash looks like a glitch |
| "Copied" / "Saved" shows before it happened | Confirm only after success; show the error otherwise | False success is worse than a slow one |
| Cancel moves while Save shows a spinner | Fixed width for the busy button, stable row layout | The user's thumb is already on the next target |
| Every tap buzzes | Haptics for success, error, selection changes, and threshold crossings only | Constant haptics stop meaning anything |
| Swipe or long-press is the only way to an action | Also offer it in a menu or visible button, plus an accessibility action | Hidden gestures are invisible to new and assistive-tech users |

## States

| Symptom | Fix | Why |
| --- | --- | --- |
| Blank screen while loading | Skeleton in the final layout, or keep stale content with a small progress cue | Keeps place and shape; avoids a jump when data lands |
| Empty list shows nothing | One line saying why it is empty and the one action that fills it | An empty screen looks broken |
| Error replaces the whole screen | Inline error near the failed part, with retry; keep what loaded | Users lose context and work otherwise |
| Disabled button gives no reason | Keep it enabled and explain on tap, or say what is missing nearby | Guessing why a button is dead is frustrating |
| Focus or scroll position lost after an update | Keep identity stable (`id` / `key`), restore scroll and focus | Re-finding your place is the most annoying regression |

## Typography and numbers

| Symptom | Fix | Why |
| --- | --- | --- |
| Changing number shifts its neighbors | iOS: `.monospacedDigit()`. Compose: `fontFeatureSettings = "tnum"`. Reserve width if the digit count changes | Proportional digits change width every update |
| Heading wraps with one word on the last line | Compose: `style.copy(lineBreak = LineBreak.Heading)`; paragraphs `LineBreak.Paragraph`. iOS: shorten the copy or allow a deliberate break | Balanced lines read as designed; an orphan reads as an accident |
| Filename or ID truncated at the end, unreadable | iOS: `.truncationMode(.middle)`. Compose 1.8+: `TextOverflow.MiddleEllipsis` | The distinguishing part is often the end |
| Long text runs edge to edge on iPad / tablets | Cap reading width (~65 characters): `.frame(maxWidth: 600)` or `readableContentGuide`; Compose `widthIn(max = 600.dp)` | Long lines are hard to track back to the start |
| Text breaks at the largest size | Use text styles (`.font(.body)`, `MaterialTheme.typography`), let rows grow, switch horizontal stacks to vertical at accessibility sizes (`ViewThatFits`, `dynamicTypeSize.isAccessibilitySize`) | Fixed sizes ignore the user's setting |
| Uppercase labels look cramped | Add slight tracking (`.tracking(0.5)` / `letterSpacing = 0.5.sp`) | Capitals have no ascenders to separate them |
| Emphasis everywhere | One weight step up for emphasis; color for state, not decoration; italics only for quotes | When everything is bold nothing is |
| Typed "..." in copy | Use the ellipsis character "…" | Correct glyph, correct spacing |

## Surfaces and edges

| Symptom | Fix | Why |
| --- | --- | --- |
| Nested corners look pinched | Inner radius = outer radius − padding. iOS 26+: `ConcentricRectangle()` inside a `.containerShape(...)` | Concentric corners keep the gap even around the curve |
| Corners look slightly sharp next to system UI | iOS: `RoundedRectangle(cornerRadius:, style: .continuous)` | Matches the system's continuous-curve corners |
| Photos bleed into the background | Hairline inner outline at ~10% opacity: iOS `.overlay { RoundedRectangle(...).strokeBorder(.primary.opacity(0.1), lineWidth: 1 / displayScale) }`; Compose `Modifier.border(Dp.Hairline, onSurface.copy(alpha = 0.1f), shape)` | Gives images a consistent edge on any background |
| Card has a border, a shadow, and a divider | Pick one: border for structure, shadow for elevation, divider for list separation | Stacked edges look heavy and doubled |
| Shadows look muddy in dark mode | In dark mode raise elevation with a lighter surface color instead of a darker shadow | Shadows barely show on dark backgrounds |
| Hardcoded colors break in dark mode | Semantic colors (`Color(.secondarySystemBackground)`, `MaterialTheme.colorScheme.surfaceContainer`) | They adapt to theme and increased contrast |
| Content under the status bar or home indicator | iOS: `.safeAreaInset(edge: .bottom)` for pinned buttons. Android: `enableEdgeToEdge()` and apply `WindowInsets` padding | Edge-to-edge looks native only when controls avoid system bars |

## Icons and alignment

| Symptom | Fix | Why |
| --- | --- | --- |
| Icon looks heavier or lighter than its label | Match weight: SF Symbols inherit `.fontWeight`; pick Material Symbols weight/grade to match the text | Mismatched stroke weight reads as two styles |
| Icon + text button looks off-center | Slightly less padding on the icon side than the text side (e.g. 12 vs 16) | The icon's empty bounds add visual space |
| Selected tab icon changes size | Switch to the filled variant (`.symbolVariant(.fill)`, filled Material icon) at the same size | Size changes jiggle the bar |
| Back / forward arrows wrong in RTL | `.flipsForRightToLeftLayoutDirection(true)`; Compose `Icons.AutoMirrored.*` | Direction must follow reading order |
| Mixed icon sets | One family (SF Symbols or Material Symbols) everywhere, custom icons drawn to the same grid | Mixed families look assembled, not designed |
| Icon pops in or out abruptly | iOS: `.contentTransition(.symbolEffect(.replace))`. Compose: fade + small scale from ~0.8 (see mobile-motion "Content swap") | A soft swap reads as the same control changing state |

## Motion details

Values and full recipes live in the `mobile-motion` skill. The checks that matter for polish:

- **Interruptible:** gestures and toggles use springs that start from the current position and
  velocity; tapping again mid-animation must reverse smoothly, not restart.
- **Origin-aware:** menus scale from their anchor (`.scaleEffect(anchor:)`,
  `TransformOrigin`); modals and alerts stay centered.
- **Start near full size:** surfaces enter from ~0.95 scale with opacity, never from 0.
- **Quiet exits:** exits are shorter and move less than entrances; the user already decided.
- **Split, then stagger:** animate heading, body, and actions separately with a small delay
  between them, not one block. Keep the total short and skip it under Reduce Motion.
- **Frequency check:** if users see it many times a day, make it instant or use the system default.

## Before you call it done

- Light and dark mode, increased contrast.
- Smallest and largest text size (accessibility sizes included).
- Longest real content, empty content, right-to-left.
- VoiceOver / TalkBack reads controls in a sensible order with real labels.
- Reduce Motion path ends in the same final state.
- Tried on a physical device at normal speed, if available; otherwise say which checks were code-only.
