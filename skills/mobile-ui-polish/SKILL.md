---
name: mobile-ui-polish
license: MIT
description: >-
  Detail pass on native mobile UI (SwiftUI, UIKit, Jetpack Compose) whose layout already works:
  states, feedback, touch targets, numbers and formatting, locale, typography details, corners,
  edges, icons, alignment. Use when a screen "feels off" in the details, jumps between states,
  responds awkwardly to taps, or needs a pre-ship detail review. If the screen looks plain,
  default, or generic as a whole, or the ask is to make it look good, use mobile-app-design first;
  for building animations use mobile-motion.
---

# Mobile UI Polish

Taste is not a preference. It is a reason you can say out loud: "the count shifts the label because
its digits change width". Most of these details are never noticed when they are right and always
felt when they are wrong. Many small correct details add up to an app people trust.

Every rule in this skill carries its **why**. Apply a rule where its why holds, not everywhere out
of habit. If you cannot state why a change makes the screen better for the person using it, do not
make it.

## Posture

- **Respect what exists, when something exists.** Keep the product's identity, design system, tokens, and conventions.
  Compare against a nearby screen that already feels right and reuse its components. A different
  taste is not a reason to change a consistent app.
- **Look before you add.** Before suggesting a new style or helper, search the whole repo,
  including design-system packages and modules, for what already exists: press/button styles,
  hit-target modifiers, haptic managers, number and unit formatters, spacing and radius tokens.
  Fixes should use those by name. Propose a new shared piece only when none exists, and say you
  looked.
- **Biggest problem first.** Name the one thing that most hurts the screen before listing details.
- **Smallest fix.** Change the fewest lines that resolve the issue, then check it again.
- **The device is the truth.** Simulator and previews hide haptics, touch latency, real scrolling,
  and the 1x speed feel. Say which findings you could only check in code or a screenshot.

## Workflow

0. **See the screen, then triage.** Run it and take a screenshot, or render a preview, before
   reading code; say so if you cannot. If the screen is mostly stock defaults with no visual
   direction (plain list, default-blue buttons, no hierarchy), that is the biggest problem: say
   so first and use `mobile-app-design` for the layout before spending effort on details.
1. **Find the moment.** Reproduce what feels wrong: tap twice fast, rotate, switch to dark mode,
   turn on the largest Dynamic Type / font scale, use a long name, add a digit to a number, go
   offline. A detail is worth fixing when you can point at what someone sees or feels.
2. **Follow the action through every state.** Idle, pressed, released, cancelled (finger dragged
   off), disabled, loading, empty, error, success. A control that works in one state and not
   another is the most common polish bug.
3. **Read the logic behind what is shown.** Many "looks wrong" bugs are code bugs: number
   parsing that ignores the locale's decimal separator, values truncated instead of rounded,
   colors or limits chosen by switching on display text that gets localized, a field and a
   stepper that update the same value and drift apart, hardcoded English next to localized
   strings. Read the handlers and formatters, not only the view tree. Then check every number,
   unit, date, and plural on the screen against a non-English locale: `String(format:)`, string
   interpolation of a `Double`, a fixed date or time pattern, and hand-built plurals like
   "item(s)" all ignore it. Use the platform formatters (`.formatted()`, `Measurement`,
   `Text(_:format:)`; `NumberFormatter`/`DateFormat` with the user's locale on Android). A
   finding that a format is wrong should name the locale effect, not only rounding.
4. **Match the symptom** to a section of `references/details.md` and apply its fix in the
   project's own framework and tokens.
5. **Verify at real speed.** Watch at normal speed first; then use slow animations (Simulator
   Debug ▸ Slow Animations, Android animator scale 5x) to find the frame that jumps. Check Reduce
   Motion, dark mode, and the largest text size.

## Principles

1. **Keep the target still.** When a label, count, or icon changes, its neighbors must not move.
   *Why:* moving targets cause mis-taps and read as glitches. Reserve space for the widest state,
   use monospaced digits, keep a button's width fixed while it shows a spinner.
2. **Respond on touch-down.** Pressed feedback starts when the finger lands, not when it lifts.
   *Why:* a press that waits for release feels laggy even when the action is instant.
3. **Show where things came from.** Menus and popovers grow from their trigger; sheets come from
   their edge; a detail view grows from the tapped item. *Why:* origin tells the user what they
   just opened and how to get back.
4. **Decide whether to animate at all.** Things seen hundreds of times a day (tab switches,
   keyboard shortcuts, list scrolling) should be instant or system-default. *Why:* motion that is
   charming once becomes a delay the hundredth time.
5. **Nothing appears from nothing.** Surfaces start slightly smaller (about 0.95) and transparent,
   never from scale 0. *Why:* real objects have size before they arrive; scale 0 reads as a pop.
6. **Align what the eye sees.** Nested corners share a center; icon padding is balanced optically,
   not numerically; glyph weight matches the label beside it. *Why:* geometric alignment often
   looks wrong because shapes have uneven visual mass.
7. **Give each edge one job.** Borders show structure or state, shadows show elevation, dividers
   separate list content. *Why:* stacking all three makes surfaces look heavy and doubled.
8. **Test the content that breaks the mock.** Longest real name, empty value, 10× the expected
   count, right-to-left, largest Dynamic Type. *Why:* placeholder content hides every truncation
   and wrapping bug.
9. **Be generous with touch, precise with visuals.** Hit areas at least 44 pt (iOS) / 48 dp
   (Android) even when the visible control is smaller. *Why:* fingers are imprecise; the visual
   can stay small without punishing the thumb.

## Avoid the generic look

These patterns make an app look templated or AI-generated. Remove them unless the product's
identity asks for them:

- Three identical feature cards in a row; every section in its own rounded card.
- Gradient or glow on everything; default purple/indigo accent with no link to the brand.
- Small uppercase "eyebrow" labels over every heading; numbered 01/02/03 sections.
- Decorative badges, sparkles, and emoji standing in for icons; mixed icon families.
- Centered text everywhere; hero headings on a utility screen.
- Placeholder or invented copy: fake stats, testimonials, features, or success messages.

Instead: take color from the product's content or brand, use one icon family (SF Symbols /
Material Symbols) at matching weight, write real words, and let the most important content or
action dominate the screen.

## Common mistakes

| Tempting fix | Check first |
| --- | --- |
| Add a spring to a sluggish sheet | Is a delay or a long exit blocking the next tap? |
| Increase every corner radius | Do the nested corners actually share an inset? |
| Add monospaced digits to a jumping count | Does the digit count or separator change too? |
| Add a shadow to separate a card | Is the background contrast already enough? |
| Animate a list update | How often does it happen? Would instant be better? |
| Hide a control until long-press | Can VoiceOver/TalkBack and new users still find it? |

## Review format

Keep reviews read-only unless asked to change code. Start with the single biggest issue, then one
table, one row per finding, with `path:line` evidence:

| Where | Before | After | Why |
| --- | --- | --- | --- |
| `CartRow.swift:42` | `Text("\(total)")` | `Text(total, format: .currency(code:)).monospacedDigit()` | Total shifts the stepper as digits change |

- **quick:** primary path only, up to 5 high/medium findings.
- **full (default):** the requested scope, up to 15 findings, every category in `details.md`.
- Never fill a quota. List candidates you checked and rejected in one line, what you verified on
  a device versus in code, and end with a one-line verdict.

## References

- `references/details.md` — symptom → fix catalog with SwiftUI and Compose snippets.
- For motion values and recipes, use the `mobile-motion` skill if installed.
- For exact Apple specs (control sizes, spacing, component behavior), check the `apple-hig` skill if
  installed (<https://github.com/justinwetch/HIGAgentSkills>) rather than recalling values; cite
  the guideline in the Why column.
- Attribution for adapted principles: `ATTRIBUTION.md`.
