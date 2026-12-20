---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

WaterRow.swift uses String(format: "%.1f L") which ignores the locale decimal separator and units; should use Measurement or locale-aware formatting.
