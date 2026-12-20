---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

SummaryCard.swift: the changing calorie numbers are not monospaced/tabular (no monospacedDigit or numericText content transition), so the text shifts width as digits change.
