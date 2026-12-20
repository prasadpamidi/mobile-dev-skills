---
type: regex
target: {source: file, path: Sources/MacroToday/PortionField.swift}
match: not_contains
pattern: 'replacingOccurrences\(of: ",", with: ""\)'
---

Fixed when the comma-stripping parse is gone.
