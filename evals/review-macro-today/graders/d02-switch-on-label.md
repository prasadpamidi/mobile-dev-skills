---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

MacroRow.swift chooses the bar color by switching on the localized label string ("Protein", "Carbs", "Fat"), which breaks in other languages; it should key off a stable identifier or enum.
