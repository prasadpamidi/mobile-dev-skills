# Agent instructions

## Skills

Before writing or reviewing code in these areas, invoke the matching skill. Do not work from memory
when a skill covers the task.

| When the task is… | Invoke |
| --- | --- |
| A new screen or flow, a redesign, or a screen that looks generic | `mobile-app-design` |
| An animation, transition, spring, or motion review (SwiftUI or Compose) | `mobile-motion` |
| A detail or polish pass: states, touch targets, typography, numbers, edges | `mobile-ui-polish` |
| An exact Apple spec, component behavior, or platform convention | `apple-hig` |
| SwiftUI views, state, or modern SwiftUI APIs | `swiftui-expert-skill` |
| async/await, actors, Sendable, or Swift 6 concurrency errors | `swift-concurrency` |
| Writing or migrating tests with Swift Testing | `swift-testing-expert` |
| Compose state, effects, components, animation, or UI tests | the matching `compose-*` skill |
| Kotlin coroutines, Flow, or public Kotlin API design | `kotlin-concurrency-and-flow`, `kotlin-api-design` |
| Compose performance or adaptive layouts | `jetpack-compose-performance`, `adaptive` |
| Window insets or edge-to-edge | `edge-to-edge` |

Remove rows for skills this project does not install. Project conventions in this file and the
codebase take precedence over a skill's defaults: reuse the project's design tokens, components,
and patterns.
