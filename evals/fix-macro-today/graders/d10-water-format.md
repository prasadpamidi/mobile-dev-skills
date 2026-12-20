---
type: regex
target: {source: file, path: Sources/MacroToday/WaterRow.swift}
match: not_contains
pattern: 'String\(format: "%.1f L"'
---

Fixed when the locale-blind format string is gone.
