---
name: mobile-app-design
license: MIT
description: >-
  Design, redesign, or review the look and structure of native mobile screens and flows (SwiftUI,
  UIKit, Jetpack Compose, React Native): layout, hierarchy, typography, color, states, and platform
  behavior. Use when a screen looks generic, plain, default, unfinished, or AI-generated; when asked
  to make it look polished, native, modern, or good; for a new screen or flow; or for a whole-screen
  design review. Not for web-only pages. For detail fixes on a screen whose design already works,
  use mobile-ui-polish.
---

# Mobile App Design

A capable model already produces a tidy default: grey grouped background, white cards, a progress
ring, system blue, a list. That is the floor, not the goal. This skill exists to get past it: one
clear idea per screen, a hierarchy you can read in a second, and a result you have checked as it
renders, not as you imagined it.

## Workflow

### 1. Look, then name the job

Render the current screen first (Simulator/emulator screenshot, Xcode or Compose preview, snapshot
test). If you cannot render, say so and reason from the code with the width math in step 5.

Write two lines before changing anything:

- **Job:** the one question a person opens this screen to answer, in their words.
- **Idea:** one design decision that answers that job for *this* product and would look wrong in a
  competitor's app. Encode it in hierarchy, data, or behavior, not decoration. "A ring with the
  number inside" is not an idea; it is the
  default for any progress screen.

Keep existing routes, state, behavior, and public API unless asked. Reuse the project's design
system and tokens when it has one; when the screen is stock defaults, you are choosing the system.

### 2. Build the hierarchy around one hero

- **One hero per screen.** The answer to the job is the largest, heaviest element. Everything else
  is visibly secondary. If two things compete, demote one.
- **Say each fact once.** Do not show the same value twice in two forms (a number and a percentage
  of it, a total in the header and again in the section). Pick the form that answers the job.
- **Numbers read as numbers.** Value large with tabular digits, unit smaller and lighter beside it,
  a short label above. Format with the locale's formatters.
- **Three text levels, not six.** Title, body, secondary. Section headers are real headers (bold,
  primary color); grey, small headers make a screen read as a settings page.
- **Group by meaning, not by habit.** Cards separate things a person treats as separate. Do not
  wrap every section in its own card and never nest cards in cards; a list can sit on the
  background with dividers.

### 3. Make it this product's, not a template

Pick, and state, each of these:

- **Accent:** one color drawn from the product's content or brand, used for the hero and primary
  actions only. Not system blue by default, not on every icon.
- **Type:** the platform face, with one deliberate move: a rounded or condensed display weight for
  the hero number, or a tighter large title. One move, applied consistently.
- **Density:** generous for glanceable screens, compact for lists people scan.
- **Signature:** one element that carries the idea from step 1 (a timeline instead of a list, a
  map instead of a list of places, a header that changes with the time of day, a card that changes with progress). If you removed it
  and nothing were lost, it is decoration; cut it.

Then run the template test: list the screen's elements. If the list would describe most apps in
the category, push the signature or the hierarchy further before polishing anything.

### 4. Design every state the job has

Empty, loading, partial, over the limit or goal, error, offline, and just-acted (the moment after
a tap: what confirms it, where, for how long). Show feedback where the action happened, not in a
distant banner. Use motion only for changes of place or state, and honor Reduce Motion.

### 5. Fit the real width before you ship it

Agents misjudge width most. At a 390 pt phone width with 16 pt margins, about 358 pt is usable:
roughly 40 characters of body text per line, fewer at larger Dynamic Type sizes.

- A row of chips, tabs, or buttons must either fit at the default text size, wrap to a second row,
  or scroll with an obvious cue. Never clip a label at the screen edge by accident.
- Secondary lines stay on one line; if `time · detail · detail` wraps, cut a detail.
- Test the longest real value, a 4-digit number, and the largest accessibility text size.
- Touch targets at least 44 pt (iOS) / 48 dp (Android), even when the visual is smaller.

### 6. Check the render, then fix the top three

Build and look at a screenshot at phone size. If you cannot render, say so in the summary and list
what you could not check. Then, in order:

1. **One-second test:** what do you see first? It must be the hero.
2. **Edges:** anything clipped, wrapped, or colliding with safe areas or the keyboard.
3. **Repeats:** any value shown twice; any section that is a card for no reason.
4. **Text as rendered:** plurals, units, dates, truncation. Localization APIs such as SwiftUI's
   automatic grammar agreement depend on the app's setup and can silently fall back.
5. **Template test** from step 3, again.

Fix the three highest-impact problems, re-check, then summarize: the job, the idea, what changed,
and what you could not verify. For a review-only request, report findings in that order with the
screen and state each one appears in.

## Platform defaults

Treat iOS and Android as siblings: shared content and intent, native navigation, system bars,
sheets, menus, back behavior, and feedback on each. Respect safe areas, edge-to-edge, cutouts, large
windows, and foldables where the product supports them; reflow rather than stretch. Read
[`references/platform-decisions.md`](references/platform-decisions.md) for platform choices and
framework examples, and [`references/review-checklist.md`](references/review-checklist.md) for a
compact final pass. [`examples/screen-direction.md`](examples/screen-direction.md) shows a brief
turned into a job, an idea, and decisions.

## Companion skills

When the `apple-hig` skill is installed (Apple Human Interface Guidelines, from
<https://github.com/justinwetch/HIGAgentSkills>), use it for exact Apple component specs and
measurements instead of recalling them. Use `mobile-motion` for animation and `mobile-ui-polish`
for a detail pass once the design works. If a companion is not installed, continue without it.
