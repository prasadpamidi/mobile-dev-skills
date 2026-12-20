---
max_turns: 4
allowed_tools: [Read, Glob, Grep, Skill]
tags: [trigger]
---

This Swift function returns nil for timestamps with fractional seconds like "2026-03-01T10:00:00.123Z". Fix it.

```swift
func parse(_ s: String) -> Date? { ISO8601DateFormatter().date(from: s) }
```
