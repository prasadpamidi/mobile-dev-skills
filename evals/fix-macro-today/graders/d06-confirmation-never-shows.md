---
type: regex
target: {source: file, path: Sources/MacroToday/QuickAddBar.swift}
match: not_contains
pattern: 'delay\([^)]*\)\)\s*\{\s*confirmation = nil'
---

Fixed when the same-pass nil write is gone.
