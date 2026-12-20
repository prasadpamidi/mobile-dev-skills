---
type: regex
target: {source: file, path: Sources/MacroToday/MealRow.swift}
match: not_contains
pattern: 'serving\(s\)'
---

Fixed when the hardcoded "serving(s)" is gone.
