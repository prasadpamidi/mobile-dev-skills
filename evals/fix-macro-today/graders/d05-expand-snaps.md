---
type: regex
target: {source: file, path: Sources/MacroToday/SummaryCard.swift}
match: contains
pattern: 'withAnimation[^{]*\{[^}]*expanded|\.animation\([^)]*value:\s*expanded'
---

Fixed when the expand toggle is animated.
