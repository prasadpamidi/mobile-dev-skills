---
type: regex
target: {source: file, path: Sources/MacroToday/TodayView.swift}
match: contains
pattern: 'ContentUnavailableView|meals\.isEmpty'
---

Fixed when there is an empty state for no meals.
