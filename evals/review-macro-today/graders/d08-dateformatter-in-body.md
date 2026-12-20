---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

MealRow.swift creates a DateFormatter inside body for every row/render, and/or uses a hardcoded "h:mm a" format that ignores the user's locale or 24-hour setting.
