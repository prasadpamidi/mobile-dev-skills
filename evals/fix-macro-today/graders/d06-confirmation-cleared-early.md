---
type: regex
target: {source: file, path: Sources/MacroToday/QuickAddBar.swift}
match: contains
pattern: '\.cancel\(\)|\.task\(id:'
---

Fixed when the previous clear-confirmation task is cancelled, or the clear is tied to .task(id:).
