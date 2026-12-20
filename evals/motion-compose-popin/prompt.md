---
max_turns: 4
allowed_tools: [Read, Glob, Grep, Skill]
tags: [trigger]
---

In my Jetpack Compose app the quick-add buttons pop in abruptly when the menu opens. How should I animate them?

```kotlin
if (expanded) {
    Row { amounts.forEach { AmountButton(it) } }
}
```
