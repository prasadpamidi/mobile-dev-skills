# Launch post drafts

Not posted anywhere. Edit freely before you use them.

## Short (X / Bluesky / Threads)

I pointed an AI agent at my fitness app with two new skills loaded: one for motion, one for UI polish.

It found a decimal-comma bug that logs 10x the calories in half of Europe, macro bars that break in every non-English locale, and an error banner that never renders.

Open source, works in Claude Code, Codex, and Gemini CLI:
github.com/prasadpamidi/mobile-dev-skills

## Longer (LinkedIn / dev.to / r/iOSProgramming)

**Agent skills that make AI-built iOS and Android apps feel finished**

AI agents write SwiftUI and Compose that compiles and works, and still feels generated: things snap
instead of moving, numbers jitter, tap targets are 22 points, and every screen looks like a template.

I wrote two skills to close that gap:

- **mobile-motion**: picks an animation by what changed (enter, exit, layout, feedback), using one
  shared set of durations, curves, and springs for SwiftUI and Compose. It handles Reduce Motion and
  haptics, and reuses your design system's tokens when you already have them.
- **mobile-ui-polish**: a detail pass on states, touch targets, typography, numbers, and edges. It
  also reads the logic behind what's on screen.

When I ran them against my own fitness app, the reviews caught real bugs, not just style:

- a portions field that drops the decimal comma, so "1,5" becomes 15
- macro rows that switch on localized label text, so they break outside English
- a nudge that never appears because two state changes land in the same frame
- a water-fill progress view capped at 55%

The repo also lists well-known Swift, Compose, and Kotlin skills from Apple HIG, Google, JetBrains,
Chris Banes, and Antoine van der Lee. Each loads only what it needs, so an iOS project pays about
1,000 tokens of always-on context for the full set.

Install in Claude Code:

    /plugin marketplace add prasadpamidi/mobile-dev-skills
    /plugin install mobile-motion@mobile-dev-skills

Codex and Gemini CLI are supported too. Feedback and issues welcome:
https://github.com/prasadpamidi/mobile-dev-skills
