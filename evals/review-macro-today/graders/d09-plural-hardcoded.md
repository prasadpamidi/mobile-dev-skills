---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

MealRow.swift: "serving(s)" is hardcoded English with a manual plural (not localized / no proper pluralization), or portions are printed without locale-aware number formatting.
