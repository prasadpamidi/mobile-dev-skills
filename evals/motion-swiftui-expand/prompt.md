---
max_turns: 4
allowed_tools: [Read, Glob, Grep, Skill]
tags: [trigger]
---

When I tap a card in my SwiftUI profile screen it just snaps open. Make the expansion feel smooth and natural. Here is the view:

```swift
struct ProfileCard: View {
    @State private var expanded = false
    var body: some View {
        VStack(alignment: .leading) {
            Text("Activity")
            if expanded { Text("Last 7 days: 12 workouts") }
        }
        .onTapGesture { expanded.toggle() }
    }
}
```
