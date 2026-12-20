# Recipes

Each recipe uses the tokens from `tokens.md` (`Motion.*`). Minimum versions: iOS 17 for SwiftUI
(`keyframeAnimator`, `.sensoryFeedback`, `numericText`), Compose 1.7 for `Modifier.animateItem()`.
Every recipe lists its **reduced** form (Reduce Motion on) and its **haptic**, if any.

In SwiftUI, read `@Environment(\.accessibilityReduceMotion) private var reduceMotion`. In Compose,
use `val reduced = LocalContext.current.isMotionReduced()` (from `tokens.md`).

---

## Enter and exit

A surface appears (toast, banner, inline card, floating panel). Rise in on `enter`, leave faster
on `exit` with no movement.

**SwiftUI**

```swift
if showToast {
    ToastView()
        .transition(reduceMotion ? .opacity : .asymmetric(
            insertion: .offset(y: Motion.rise).combined(with: .opacity),
            removal: .opacity))
}
// trigger
withAnimation(reduceMotion ? Motion.reduced : (show ? Motion.enter() : Motion.exit())) { showToast = show }
```

**Compose**

```kotlin
AnimatedVisibility(
    visible = showToast,
    enter = if (reduced) fadeIn(Motion.reduced()) else
        fadeIn(Motion.enter()) + slideInVertically(Motion.enter()) { with(density) { Motion.Rise.roundToPx() } },
    exit = fadeOut(if (reduced) Motion.reduced() else Motion.exit()),
) { Toast() }
```

**Reduced:** fade only. **Haptic:** none, unless the toast reports an error.
For a group (headline + body + button), delay each item by `Motion.stagger`; under Reduce Motion
show the group at once.

---

## Content swap

One slot changes its content: a label ("Save" → "Saved"), an icon (play ↔ pause), a status line.
Old content leaves up and fades; new content rises in.

**SwiftUI**

```swift
// Icons: let SF Symbols do it.
Image(systemName: isPlaying ? "pause.fill" : "play.fill")
    .contentTransition(.symbolEffect(.replace))

// Text or any view: give it an identity so SwiftUI treats it as a new view.
Text(status)
    .id(status)
    .transition(reduceMotion ? .opacity : .asymmetric(
        insertion: .offset(y: Motion.nudge).combined(with: .opacity),
        removal: .offset(y: -Motion.nudge).combined(with: .opacity)))
    .animation(reduceMotion ? Motion.reduced : Motion.enter(Motion.Duration.quick), value: status)
```

**Compose**

```kotlin
AnimatedContent(
    targetState = status,
    transitionSpec = {
        if (reduced) fadeIn(Motion.reduced()) togetherWith fadeOut(Motion.reduced())
        else (fadeIn(Motion.enter(Motion.QUICK)) + slideInVertically(Motion.enter(Motion.QUICK)) { it / 3 }) togetherWith
            (fadeOut(Motion.exit()) + slideOutVertically(Motion.exit()) { -it / 3 })
    },
    label = "status",
) { Text(it) }
```

**Reduced:** cross-fade. **Haptic:** none.
Keep the slot's size stable (fixed width or `SizeTransform`) so neighbors do not jump.

---

## Numbers

A count, price, or stat changes. Digits roll in the direction of the change.

**SwiftUI**

```swift
Text(value, format: .number)
    .monospacedDigit()
    .contentTransition(reduceMotion ? .opacity : .numericText(value: Double(value)))
    .animation(reduceMotion ? Motion.reduced : Motion.lively, value: value)
```

**Compose**

```kotlin
AnimatedContent(
    targetState = value,
    transitionSpec = {
        val up = targetState > initialState
        if (reduced) fadeIn(Motion.reduced()) togetherWith fadeOut(Motion.reduced())
        else (slideInVertically(Motion.lively()) { if (up) it else -it } + fadeIn(Motion.enter(Motion.QUICK))) togetherWith
            (slideOutVertically(Motion.exit()) { if (up) -it else it } + fadeOut(Motion.exit())) using
            SizeTransform(clip = true)
    },
    label = "count",
) { Text("$it", fontFeatureSettings = "tnum") }
```

**Reduced:** cross-fade. **Haptic:** none for live data; `selection` if the user stepped the value.
For values that update every second (timers, live stats) drop the slide and use the reduced form
always: frequent motion is noise.

---

## Layout change

A view expands, collapses, or resizes (disclosure, "show more", card that grows).

**SwiftUI**

```swift
VStack { header; if expanded { details } }
    .clipped()
// trigger
withAnimation(reduceMotion ? Motion.reduced : Motion.smooth) { expanded.toggle() }
// chevron
Image(systemName: "chevron.down").rotationEffect(.degrees(expanded ? 180 : 0))
```

**Compose**

```kotlin
Column(Modifier.animateContentSize(if (reduced) Motion.reduced() else Motion.smooth())) {
    Header(); if (expanded) Details()
}
val turn by animateFloatAsState(if (expanded) 180f else 0f, Motion.smooth(), label = "chevron")
Icon(Icons.Default.ExpandMore, null, Modifier.rotate(turn))
```

**Reduced:** instant resize, cross-fade the content. **Haptic:** none.

---

## Shared element

The same thing moves from one place to another: a selection pill sliding between tabs, a
thumbnail becoming a detail header.

**SwiftUI**

```swift
@Namespace private var ns
ForEach(tabs) { tab in
    Text(tab.title).background {
        if tab == selected {
            Capsule().fill(.tint.opacity(0.15)).matchedGeometryEffect(id: "pill", in: ns)
        }
    }
    .onTapGesture { withAnimation(Motion.snappy) { selected = tab } }
}

// List → detail (iOS 18+): system zoom transition.
NavigationLink(value: item) { Thumb(item).matchedTransitionSource(id: item.id, in: ns) }
// destination
Detail(item).navigationTransition(.zoom(sourceID: item.id, in: ns))
```

**Compose**

```kotlin
// Selection pill: animate its position from measured tab bounds.
val x by animateDpAsState(tabOffsets[selectedIndex], Motion.snappy(), label = "pill")
Box(Modifier.offset(x = x).width(tabWidths[selectedIndex]).height(32.dp)
    .background(MaterialTheme.colorScheme.secondaryContainer, CircleShape))

// List → detail: SharedTransitionLayout + Modifier.sharedElement (experimental API).
```

**Reduced:** jump the pill without sliding (`Motion.reduced`); keep the system navigation
transition, which already respects Reduce Motion. **Haptic:** `selection` on tab change.
Prefer the platform `Picker(.segmented)` / `SegmentedButton` unless the design needs a custom bar.

---

## Success

An action completed (sent, saved, paid, uploaded). A check pops in and draws itself, once.

**SwiftUI**

```swift
struct Check: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: r.minX + r.width * 0.2, y: r.midY))
            p.addLine(to: CGPoint(x: r.minX + r.width * 0.42, y: r.maxY - r.height * 0.25))
            p.addLine(to: CGPoint(x: r.maxX - r.width * 0.18, y: r.minY + r.height * 0.25))
        }
    }
}

Check()
    .trim(from: 0, to: done ? 1 : 0)
    .stroke(.green, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
    .frame(width: 40, height: 40)
    .scaleEffect(done || reduceMotion ? 1 : Motion.popFrom)
    .animation(reduceMotion ? Motion.reduced : Motion.bouncy, value: done)
    .sensoryFeedback(.success, trigger: done) { _, new in new }
```

On iOS 26+, an SF Symbol with `.symbolEffect(.drawOn, isActive:)` does the same with less code.

**Compose**

```kotlin
val progress by animateFloatAsState(
    if (done) 1f else 0f,
    if (reduced) Motion.reduced() else Motion.enter(Motion.EMPHASIZED), label = "check")
val haptics = LocalHapticFeedback.current
LaunchedEffect(done) { if (done) haptics.performHapticFeedback(HapticFeedbackType.LongPress) }

Canvas(Modifier.size(40.dp)) {
    val check = Path().apply {
        moveTo(size.width * 0.2f, size.height * 0.5f)
        lineTo(size.width * 0.42f, size.height * 0.75f)
        lineTo(size.width * 0.82f, size.height * 0.25f)
    }
    val measure = PathMeasure().apply { setPath(check, false) }
    val drawn = Path().also { measure.getSegment(0f, measure.length * progress, it, true) }
    drawPath(drawn, Color(0xFF2E7D32), style = Stroke(4.dp.toPx(), cap = StrokeCap.Round, join = StrokeJoin.Round))
}
```

**Reduced:** show the finished check with a fade. **Haptic:** success (iOS), confirm/long-press
(Android). If a spinner precedes it, swap spinner → check with **Content swap**.

---

## Error

Input was rejected (wrong code, invalid field). The field shakes once, turns the error color, and
shows a message. The message is what matters; the shake is a pointer.

**SwiftUI**

```swift
field
    .keyframeAnimator(initialValue: 0.0, trigger: failedAttempts) { view, x in
        view.offset(x: reduceMotion ? 0 : x)
    } keyframes: { _ in
        for x in [Motion.nudge, -Motion.nudge, Motion.nudge * 0.6, -Motion.nudge * 0.6, 0] {
            LinearKeyframe(x, duration: 0.06)
        }
    }
    .sensoryFeedback(.error, trigger: failedAttempts)
```

**Compose**

```kotlin
val shake = remember { Animatable(0f) }
val haptics = LocalHapticFeedback.current
LaunchedEffect(failedAttempts) {
    if (failedAttempts == 0 || reduced) return@LaunchedEffect
    haptics.performHapticFeedback(HapticFeedbackType.LongPress)
    for (x in listOf(1f, -1f, 0.6f, -0.6f, 0f)) shake.animateTo(x * Motion.Nudge.value, tween(60))
}
TextField(..., isError = error != null, modifier = Modifier.offset(x = shake.value.dp))
```

**Reduced:** no shake; color and message only. **Haptic:** error (iOS), a single strong tick
(Android). Move accessibility focus to the message or post an announcement.

---

## Press

Buttons and tappable cards dip on press and spring back on release.

**SwiftUI**

```swift
struct PressStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? Motion.pressScale : 1)
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(Motion.snappy, value: configuration.isPressed)
    }
}
```

**Compose**

```kotlin
val source = remember { MutableInteractionSource() }
val pressed by source.collectIsPressedAsState()
val scale by animateFloatAsState(if (pressed && !reduced) Motion.PRESS_SCALE else 1f, Motion.snappy(), label = "press")
Card(onClick = onClick, interactionSource = source, modifier = Modifier.graphicsLayer { scaleX = scale; scaleY = scale }) { ... }
```

**Reduced:** opacity dip only. **Haptic:** none (system buttons already give feedback where due).
Do not add this to plain list rows; they already highlight.

---

## Loading

Unknown wait: platform spinner (`ProgressView`, `CircularProgressIndicator`). Known progress: a
determinate bar animated with `Motion.move()`.

- Show the spinner only after ~300 ms; once shown, keep it at least ~500 ms. This avoids a flash
  on fast responses.
- In a button, swap the label for the spinner with **Content swap** and keep the button's width
  fixed. Disable the button while loading.
- AI "thinking" status: cycle the status text with **Content swap**. A shimmer loop is optional;
  stop it under Reduce Motion.

**Reduced:** spinners stay (they carry meaning); decorative loops stop. **Haptic:** none.

---

## Skeleton to content

Placeholder shapes in the content's final layout, gently pulsing, then cross-fading to the real
content without a layout jump.

**SwiftUI**

```swift
Group {
    if let item { Row(item).transition(.opacity) }
    else { Row(.placeholder).redacted(reason: .placeholder).phaseAnimator([0.45, 0.85]) { v, o in
        v.opacity(reduceMotion ? 0.6 : o) } animation: { _ in .easeInOut(duration: 0.8) } }
}
.animation(Motion.enter(Motion.Duration.emphasized), value: item != nil)
```

**Compose**

```kotlin
Crossfade(targetState = item, animationSpec = Motion.enter(Motion.EMPHASIZED), label = "skeleton") { loaded ->
    if (loaded != null) Row(loaded) else {
        val pulse by rememberInfiniteTransition(label = "pulse").animateFloat(
            0.45f, 0.85f, infiniteRepeatable(tween(800), RepeatMode.Reverse), label = "alpha")
        RowPlaceholder(Modifier.alpha(if (reduced) 0.6f else pulse))
    }
}
```

**Reduced:** static placeholder, cross-fade to content. **Haptic:** none.

---

## Drag and release

A custom card or panel follows the finger and, on release, either dismisses or springs back. Use
the platform sheet when you can; this is for custom surfaces.

Rules: no animation while dragging (follow the finger exactly); resist dragging the wrong way;
decide on release by distance **or** speed; animate the release with a spring that starts from the
finger's velocity.

**SwiftUI**

```swift
@GestureState private var drag: CGFloat = 0

panel
    .offset(y: max(drag, drag * 0.3))           // rubber-band upward
    .gesture(DragGesture()
        .updating($drag) { v, s, _ in s = v.translation.height }
        .onEnded { v in
            let flick = v.predictedEndTranslation.height - v.translation.height > 120
            if v.translation.height > panelHeight * 0.3 || flick {
                withAnimation(Motion.exit()) { isPresented = false }
            }
            // otherwise @GestureState resets with the smooth spring below
        })
    .animation(drag == 0 ? Motion.smooth : nil, value: drag)   // follow the finger, spring back on release
```

**Compose**

```kotlin
val offset = remember { Animatable(0f) }
val scope = rememberCoroutineScope()
Modifier
    .offset { IntOffset(0, offset.value.roundToInt()) }
    .draggable(
        state = rememberDraggableState { delta ->
            scope.launch { offset.snapTo(offset.value + if (offset.value + delta < 0) delta * 0.3f else delta) }
        },
        orientation = Orientation.Vertical,
        onDragStopped = { velocity ->
            if (offset.value > panelHeightPx * 0.3f || velocity > 1500f) onDismiss()
            else offset.animateTo(0f, Motion.smooth(), initialVelocity = velocity)
        },
    )
```

**Reduced:** same gesture (it is user-driven); release with `Motion.reduced`. **Haptic:** a light
impact when crossing the dismiss threshold, once.

---

## List changes

Rows inserted, removed, or reordered. Rows enter from slightly above and fade; removed rows fade
and the gap closes; reordered rows glide.

**SwiftUI**

```swift
LazyVStack {
    ForEach(items) { item in
        Row(item).transition(reduceMotion ? .opacity
            : .asymmetric(insertion: .offset(y: -Motion.rise).combined(with: .opacity), removal: .opacity))
    }
}
// mutate inside an animation; stable `id`s make reorders glide
withAnimation(reduceMotion ? Motion.reduced : Motion.smooth) { items.insert(new, at: 0) }
```

`List` already animates inserts, deletes, and `.onMove` with system motion; prefer it for
standard lists.

**Compose**

```kotlin
LazyColumn {
    items(items, key = { it.id }) { item ->
        Row(item, Modifier.animateItem(
            fadeInSpec = Motion.enter(),
            placementSpec = if (reduced) null else Motion.smooth(),
            fadeOutSpec = Motion.exit(),
        ))
    }
}
```

**Reduced:** fades only, no sliding. **Haptic:** `selection` when a dragged row lands in a new slot;
none for data-driven changes.

---

## Streaming text

Text arrives in chunks (AI reply, live transcript). Settled text never moves; only the newest
chunk fades in.

**SwiftUI**

```swift
Text("\(settled)\(Text(fresh).foregroundStyle(.primary.opacity(freshOpacity)))")
// when a chunk arrives:
settled += fresh; fresh = chunk; freshOpacity = reduceMotion ? 1 : 0
withAnimation(Motion.enter(Motion.Duration.quick)) { freshOpacity = 1 }
```

**Compose**

```kotlin
val alpha = remember { Animatable(1f) }
LaunchedEffect(fresh) { if (!reduced) { alpha.snapTo(0f); alpha.animateTo(1f, Motion.enter(Motion.QUICK)) } }
Text(buildAnnotatedString {
    append(settled)
    withStyle(SpanStyle(color = LocalContentColor.current.copy(alpha = alpha.value))) { append(fresh) }
})
```

- Batch tokens into chunks every ~50 ms; animating every token is costly and looks noisy.
- Do not auto-scroll while the user has scrolled up.
- Accessibility: announce the reply when it finishes, not every chunk.

**Reduced:** append without fading. **Haptic:** none.
