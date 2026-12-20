---
max_turns: 4
allowed_tools: [Read, Glob, Grep, Skill]
tags: [trigger]
---

This SwiftUI row feels off: the calorie count makes the label next to it jump around and the checkbox is really hard to tap. Can you review it and tell me what to fix?

```swift
HStack {
    Button { toggle() } label: { Image(systemName: done ? "checkmark.circle.fill" : "circle") }
    Text(name)
    Spacer()
    Text("\(calories) kcal")
}
```
