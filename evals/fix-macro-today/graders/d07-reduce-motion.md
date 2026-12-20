---
type: regex
target: {source: file, path: Sources/MacroToday/SummaryCard.swift}
match: contains
pattern: 'accessibilityReduceMotion|^(?![\s\S]*repeatForever)'
---

Fixed when Reduce Motion is respected or the endless pulse is removed.
