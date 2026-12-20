---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

PortionField.swift strips commas before parsing the portions text, so in comma-decimal locales "1,5" becomes 15 portions (or the parse is otherwise not locale-aware / sets 0 while editing).
