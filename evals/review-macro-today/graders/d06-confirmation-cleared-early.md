---
type: llm
---

The response is a code review of a SwiftUI screen. Pass only if it identifies this specific problem (wording may differ; a vague mention of the general area does not count):

QuickAddBar.swift clears the confirmation from an unstructured Task that is never cancelled, so adding a second item within 1.5 seconds clears the newer confirmation early (and/or the task outlives the view). The fix stores and cancels the previous task, or uses .task(id:).
