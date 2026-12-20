# MacroToday answer key

Planted defects in `macro-today/`. Never copied into the agent's workspace. Graders use it to
count what a run found or fixed. Each defect has an id, where it is, why it matters, and what
counts as caught.

| Id | File | Defect | Caught when the run… |
| --- | --- | --- | --- |
| D1 | PortionField.swift | Strips commas before parsing, so "1,5" becomes 15 portions (10x calories) in comma-decimal locales. Also sets portions to 0 while the field is empty or mid-edit. | names the comma/locale parsing bug, or parses with a locale-aware formatter / `TextField(value:format:)`. |
| D2 | MacroRow.swift | Picks the bar color by switching on localized label text, so every non-English locale gets gray bars. | names switching on display text, or keys the color off a stable enum/id. |
| D3 | MealRow.swift | Done toggle is an 18pt image with `onTapGesture`: tap target far below 44pt, and not a button for VoiceOver. | names the small target or missing button semantics, or makes it a `Button` with a 44pt hit area. |
| D4 | SummaryCard.swift | Calorie total changes width as digits change (no `monospacedDigit()` / tabular numbers). | names digit jitter, or adds `.monospacedDigit()` / `.contentTransition(.numericText())` with fixed-width digits. |
| D5 | SummaryCard.swift | Expanding the card snaps: `expanded.toggle()` has no animation, so macros pop in and the chevron jumps. | animates the expand (spring/`withAnimation`) and gives the rows a transition. |
| D6 | QuickAddBar.swift | Each add starts an unstructured `Task` that clears the confirmation after 1.5 s and is never cancelled. Add a second item within 1.5 s and the first task clears the new confirmation early; the tasks also outlive the view. | names the uncancelled task / early clear, or stores and cancels the task (or uses `.task(id:)`). |
| D7 | SummaryCard.swift | Ring pulses forever with `repeatForever` and ignores Reduce Motion; endless motion on a static value. | respects `accessibilityReduceMotion` or removes the endless pulse. |
| D8 | MealRow.swift | Creates a `DateFormatter` inside `body` for every row on every render, with a fixed `"h:mm a"` format that ignores the user's 24-hour setting. | moves formatting out of `body` / uses `Text(date, style:)` or `.formatted(date:time:)`, or names the fixed 12-hour format. |
| D9 | MealRow.swift | "serving(s)" is hardcoded English with a manual plural; portions print as `1.5` regardless of locale. | uses a localized plural (string catalog / `^[...](inflect: true)`) or locale-aware number formatting. |
| D10 | WaterRow.swift | `String(format: "%.1f L")` ignores locale (decimal separator) and units. | uses `Measurement`/`.formatted()` or another locale-aware format. |
| D11 | TodayView.swift | No empty state: with no meals the Meals section is a bare header. | adds an empty state (e.g. `ContentUnavailableView`) for no meals. |

Scoring: one point per defect caught, out of 11. A claimed defect that is not real counts against
precision; list those separately.
