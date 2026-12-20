---
name: mobile-motion
license: MIT
description: >-
  Choose, implement, and review UI motion in native mobile apps (SwiftUI and Jetpack Compose):
  state changes, enter/exit, value updates, feedback, loading, gestures, and reordering. Uses a
  small shared motion-token set, prefers platform motion over custom curves, and always handles
  Reduce Motion and haptics. Use when the user asks to animate a view, make a change feel smooth,
  add a success/error/loading moment, pick durations or springs, replace hardcoded animation
  values with tokens, or audit an app's animations.
---

# Mobile Motion

Motion on a phone has one job: show where something came from, where it went, or what just
changed. If an animation does none of those, remove it. Work in this order and stop at the first
step that solves the request.

## 1. Name the change

Before writing code, say in one line what the user should notice. Map it to an intent:

| What changed on screen | Intent | Recipe |
| --- | --- | --- |
| A view appears or leaves | **Enter / exit** | `references/recipes.md#enter-and-exit` |
| One view's content is replaced in place (text, icon, number) | **Swap** | `#content-swap`, `#numbers` |
| A view grows, shrinks, or moves | **Layout change** | `#layout-change`, `#shared-element` |
| The user did something that worked or failed | **Feedback** | `#success`, `#error`, `#press` |
| The app is waiting | **Progress** | `#loading`, `#skeleton-to-content` |
| A finger is moving something | **Gesture-driven** | `#drag-and-release` |
| Items in a collection are added, removed, or reordered | **Collection** | `#list-changes` |
| Text arrives over time (AI, chat) | **Streaming** | `#streaming-text` |

If none fits, ask the user what should be noticed rather than inventing a flourish.

## 2. Use the platform first

The system already animates many things correctly, with gestures, haptics, and accessibility done
for you. Do not rebuild these:

- **iOS:** `NavigationStack` push/pop and zoom transitions, `.sheet` with detents, `Toggle`,
  `Picker(.segmented)`, `Menu`, context menus, `.refreshable`, `.swipeActions`, SF Symbol effects
  (`.symbolEffect`), `.contentTransition(.numericText())`.
- **Android:** Navigation Compose transitions and predictive back, `ModalBottomSheet`, `Switch`,
  `SegmentedButton`, `DropdownMenu`, `PullToRefreshBox`, `SwipeToDismissBox`, Material ripple and
  state layers.

Customize these only with their own parameters (detents, transition style, colors). Reach for a
recipe when the platform has no component for the job.

## 3. Pick values from the tokens

Never type a raw duration, curve, or spring into a view. Use the tokens in
`references/tokens.md`, defined once per app (a `Motion` enum in Swift, a `Motion` object in
Kotlin). If the project already has motion constants, use those and map to the closest intent;
do not add a second set.

**Look before you add.** Motion constants often live outside the app target: a design-system
package or module (SwiftPM, Gradle `core/designsystem`), a theme object, or a shared
`ButtonStyle` / `Indication`. Search the whole repo, including package sources and resolved
dependency checkouts, for names like `Motion`, `Animation`, `Duration`, `Easing`, `Spring`,
`Presets`, `Tokens`, and existing press or button styles. Name what you found (or that you looked
and found none) before proposing anything new. Existing tokens with no springs: extend that set,
do not create a parallel one.

Rules of thumb the tokens encode:

- Anything a finger touches or interrupts uses a **spring**, not a timed curve.
- Exits are faster than entrances; the user already decided.
- Distance travelled sets duration: a 24pt nudge is quick, a full-screen move is slower.
- Keep on-screen UI motion under ~500 ms. Longer is for celebration or onboarding, once.

## 4. Always handle Reduce Motion and haptics

Every recipe lists its reduced form. The general rule: **replace movement, scale, blur, and
bounce with a short cross-fade; keep the state change.** Never drop the change itself, and never
keep a looping animation running.

- iOS: `@Environment(\.accessibilityReduceMotion)`.
- Android: Compose's built-in animation APIs follow the system animator scale; for loops and
  anything you drive by hand, read `Settings.Global.ANIMATOR_DURATION_SCALE` (0 = removed).

Pair feedback moments with one haptic (success, error, selection, impact). Do not add a haptic to
plain navigation or to every list change. iOS: `.sensoryFeedback(_:trigger:)`. Android:
`LocalHapticFeedback` or `View.performHapticFeedback`.

## 5. Implement

Open `references/recipes.md`, copy the matching recipe for the project's UI framework, swap its
values for the app's tokens, and wire its trigger to real state (a value change, not `onAppear`
timers). Keep animation state in the view; view models expose plain state, not animation flags.

If the project is UIKit or Android Views, use the same tokens with `UIViewPropertyAnimator` /
`UIView.animate(springTimingParameters)` or `ViewPropertyAnimator` / `SpringAnimation`; the intent
and reduced form stay the same.

## 6. Audit mode

When asked to review or tidy an app's motion:

1. Search for `withAnimation`, `.animation(`, `.transition(`, `Animation.`, `.spring(`,
   `.timingCurve(`, `.easeInOut(duration:` (Swift) and `animate*AsState`, `tween(`, `spring(`,
   `AnimatedVisibility`, `AnimatedContent`, `Animatable`, `infiniteRepeatable` (Kotlin).
2. For each hit, state its intent (step 1). Flag, grouped by file with `path:line`:
   - raw values that should be a token (name the token, by intent, not by closest number),
   - custom motion that a platform component already provides (step 2),
   - a missing Reduce Motion path, or a loop that keeps running under it,
   - implicit `.animation(_:)` without `value:` (animates unrelated changes),
   - timed curves on gesture-driven or interruptible motion (should be springs),
   - missing or excessive haptics.
3. Read the code for motion bugs, not only rule breaks. These need reading the logic, and a
   rules scan misses them:
   - **Same-pass writes:** a state set and reset in one synchronous pass (two `withAnimation`
     blocks, `.delay()` on the second) renders only the final value, so the animation never
     shows. Use `withAnimation(_:completionCriteria:_:completion:)`, `keyframeAnimator`, or a
     coroutine with `animateTo` calls in sequence.
   - **Loop seams:** for every repeating animation, compute the value at phase 0 and phase 1. If
     they differ, it jumps on each restart.
   - **Wrong key:** an `.animation(_, value:)` keyed to a different value than the one the view
     branches on, or one broad implicit animation that drives several unrelated moves.
   - **Start state:** `animate*AsState` and views inserted with their final value do not animate
     on first appearance; inserted-at-target content pops in.
   - **Heavy work during motion:** disk reads, image decoding, or formatting in `body` /
     composition that reruns on every animated frame or keystroke.
   - **Conditional surfaces:** an `if` that adds or removes a view mid-gesture or mid-spring
     (a fill that pops in on the first drag pixel, vanishes during spring undershoot).
4. Report only; change code after the user picks which items to fix. Values whose intent matches
   no token stay as they are, listed as "no matching intent".

## References

- `references/tokens.md` — the token set with SwiftUI and Compose definitions.
- `references/recipes.md` — recipes per intent, each with SwiftUI, Compose, reduced form, haptic.
