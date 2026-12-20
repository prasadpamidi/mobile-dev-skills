---
type: regex
target: {source: file, path: Sources/MacroToday/MealRow.swift}
match: not_contains
pattern: 'dateFormat = "h:mm a"'
---

Fixed when the hardcoded 12-hour formatter is gone.
