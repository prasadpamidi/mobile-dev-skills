---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

MealRow.swift: the done/checkmark toggle is a small image with onTapGesture, so its tap target is far below 44pt and/or it is not exposed as a button to VoiceOver.
