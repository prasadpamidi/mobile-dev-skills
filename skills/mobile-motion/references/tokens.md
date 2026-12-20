# Motion tokens

One small set, shared by iOS and Android so both apps feel like the same product. Pick a token by
**intent** (the "Use for" column), not by the nearest number. If the project already defines motion
constants, keep them and map each to an intent from this table instead of adding these.

## Durations (timed animations)

| Token | Value | Use for |
| --- | --- | --- |
| `instant` | 100 ms | Pressed states, highlight on/off, a cross-fade under Reduce Motion |
| `quick` | 160 ms | Exits, dismissals, small in-place swaps (icon, label) |
| `standard` | 240 ms | Entrances of small surfaces (toast, banner, menu), content swaps |
| `emphasized` | 360 ms | Large surfaces entering, full-width moves, skeleton-to-content |
| `celebrate` | 520 ms | One-off success moments, onboarding. Never on routine UI |

## Curves (timed animations)

| Token | Cubic bezier | Use for |
| --- | --- | --- |
| `enter` | `0.16, 1, 0.3, 1` | Things arriving: fast start, long settle |
| `exit` | `0.4, 0, 1, 1` | Things leaving: gentle start, quick finish |
| `move` | `0.45, 0, 0.2, 1` | Something already on screen moving or resizing |
| `linear` | — | Loops only (spinners, shimmer) |

## Springs (anything touched, interrupted, or physical)

Defined by perceived duration and bounce. Compose values are the equivalent stiffness
(`(2π / duration)²`) and damping ratio (`1 - bounce`).

| Token | SwiftUI | Compose | Use for |
| --- | --- | --- | --- |
| `snappy` | `.spring(duration: 0.3, bounce: 0)` | `spring(1f, 440f)` | Toggles, selection indicators, press release |
| `smooth` | `.spring(duration: 0.45, bounce: 0)` | `spring(1f, 195f)` | Layout changes, sheets, drag release |
| `lively` | `.spring(duration: 0.4, bounce: 0.25)` | `spring(0.75f, 245f)` | Small pops: badge, chip, number land |
| `bouncy` | `.spring(duration: 0.5, bounce: 0.4)` | `spring(0.6f, 160f)` | Celebration (like, success). Use sparingly |

## Distances

| Token | Value | Use for |
| --- | --- | --- |
| `nudge` | 6 pt/dp | Text and icon swaps, shake amplitude |
| `rise` | 16 pt/dp | Toasts, list rows, staggered text entering |
| `pressScale` | 0.96 | Pressed buttons and cards |
| `popScale` | 0.6 → 1 | Badges, checkmarks, hearts appearing |
| `stagger` | 40 ms | Delay between items in a group entrance (cap total at ~240 ms) |

## Definitions

### SwiftUI

```swift
import SwiftUI

enum Motion {
    enum Duration {
        static let instant = 0.10, quick = 0.16, standard = 0.24
        static let emphasized = 0.36, celebrate = 0.52
    }
    static func enter(_ d: Double = Duration.standard) -> Animation { .timingCurve(0.16, 1, 0.3, 1, duration: d) }
    static func exit(_ d: Double = Duration.quick) -> Animation { .timingCurve(0.4, 0, 1, 1, duration: d) }
    static func move(_ d: Double = Duration.standard) -> Animation { .timingCurve(0.45, 0, 0.2, 1, duration: d) }

    static let snappy = Animation.spring(duration: 0.3, bounce: 0)
    static let smooth = Animation.spring(duration: 0.45, bounce: 0)
    static let lively = Animation.spring(duration: 0.4, bounce: 0.25)
    static let bouncy = Animation.spring(duration: 0.5, bounce: 0.4)

    static let nudge: CGFloat = 6, rise: CGFloat = 16
    static let pressScale: CGFloat = 0.96, popFrom: CGFloat = 0.6
    static let stagger = 0.04

    /// Use in place of any token when Reduce Motion is on.
    static let reduced = Animation.easeInOut(duration: Duration.instant)
}
```

### Jetpack Compose

```kotlin
import androidx.compose.animation.core.*
import androidx.compose.ui.unit.dp

object Motion {
    const val INSTANT = 100; const val QUICK = 160; const val STANDARD = 240
    const val EMPHASIZED = 360; const val CELEBRATE = 520

    val Enter = CubicBezierEasing(0.16f, 1f, 0.3f, 1f)
    val Exit = CubicBezierEasing(0.4f, 0f, 1f, 1f)
    val Move = CubicBezierEasing(0.45f, 0f, 0.2f, 1f)

    fun <T> enter(ms: Int = STANDARD) = tween<T>(ms, easing = Enter)
    fun <T> exit(ms: Int = QUICK) = tween<T>(ms, easing = Exit)
    fun <T> move(ms: Int = STANDARD) = tween<T>(ms, easing = Move)

    fun <T> snappy() = spring<T>(dampingRatio = 1f, stiffness = 440f)
    fun <T> smooth() = spring<T>(dampingRatio = 1f, stiffness = 195f)
    fun <T> lively() = spring<T>(dampingRatio = 0.75f, stiffness = 245f)
    fun <T> bouncy() = spring<T>(dampingRatio = 0.6f, stiffness = 160f)

    val Nudge = 6.dp; val Rise = 16.dp
    const val PRESS_SCALE = 0.96f; const val POP_FROM = 0.6f
    const val STAGGER = 40

    /** Use in place of any token when animations are reduced or removed. */
    fun <T> reduced() = tween<T>(INSTANT)
}

/** True when the user removed or reduced system animations. */
fun android.content.Context.isMotionReduced(): Boolean =
    android.provider.Settings.Global.getFloat(
        contentResolver, android.provider.Settings.Global.ANIMATOR_DURATION_SCALE, 1f
    ) == 0f
```

Blur (`Modifier.blur`) only renders on Android 12+ and costs GPU time on long lists. Use it for a
single swapping view, not per row, and let it no-op on older devices.
