# Mobile Dev Skills: Agent Skills for SwiftUI, Jetpack Compose, iOS and Android

**Make Claude Code, Codex, and Gemini build native iOS and Android apps that feel finished, not
generated.** Focused Agent Skills for SwiftUI and Jetpack Compose: motion that reads as intentional,
UI polish down to touch targets and tabular digits, platform-aware design, plus a curated set of
well-known Swift, Compose, and Kotlin skills from Apple HIG, Google, JetBrains, Chris Banes, and
Antoine van der Lee, loaded lean so they do not flood your context.

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![Claude Code](https://img.shields.io/badge/Claude_Code-plugin-D97757)
![Codex](https://img.shields.io/badge/Codex-skills-black)
![Gemini CLI](https://img.shields.io/badge/Gemini_CLI-extension-4285F4)
![SwiftUI](https://img.shields.io/badge/SwiftUI-F05138?logo=swift&logoColor=white)
![Jetpack Compose](https://img.shields.io/badge/Jetpack_Compose-4285F4?logo=jetpackcompose&logoColor=white)

<img src="docs/redesign-3runs.jpg" width="800" alt="Six screenshots of the same calorie-tracker screen redesigned by an agent. Top row, without skills: three similar layouts with a ring around 760 kcal left, two with the Banana quick-add chip cut off at the screen edge. Bottom row, with the mobile-app-design skill: a large 760 kcal left figure, a segmented bar with one segment per meal, visible protein, carbs and fat bars, and quick-add items that fit.">

Same redesign prompt, three runs each, screenshots from the iOS Simulator. Top row: the agent
alone. Bottom row: with `mobile-app-design`. With the skill, every run leads with one large number,
shows progress per meal, keeps macros visible, and fits the quick-add row on screen; without it,
every run falls back to a ring and two of three clip the last chip.

<img src="docs/eval-scorecard.gif" width="800" alt="Eval scorecard: the same SwiftUI review prompt run three times with and three times without the skills. With the skills the agent found 10.3 of 11 planted bugs on average; without, 8.3. The skills added the card that snaps open and calorie digits that shift width.">

```text
/plugin marketplace add prasadpamidi/mobile-dev-skills
/plugin install mobile-app-design@mobile-dev-skills
```

Codex: `codex plugin marketplace add prasadpamidi/mobile-dev-skills` · Gemini CLI:
`gemini extensions install https://github.com/prasadpamidi/mobile-dev-skills` · Any agent:
[`./install.sh`](#any-agent-install-script)

### Why these skills

- **They are measured, not just claimed.** On a SwiftUI screen with 11 planted bugs, the same review
  prompt found 10.3 bugs on average with the skills and 8.3 without (3 runs each,
  [results](evals/reports/review-macro-today.json), [how it works](#evals)).
- **They catch real bugs, not just style.** Run against a real fitness app, the motion and polish
  reviews found a decimal-comma bug that logs 10x calories, macro bars that break in every
  non-English locale, an error nudge that never renders, and a progress fill that freezes at 55%.
- **They respect your codebase.** Before proposing tokens or styles, they search your design system
  and reuse what exists.
- **They trigger when they should.** Trigger evals check each skill fires on everyday requests and
  stays quiet on unrelated work (`claude plugin eval .`).
- **They stay light.** Every skill ships with its always-on context cost; an iOS app needs about
  1,000 tokens for the full set.

## What belongs here

- Product shaping and mobile UI/UX design
- Native iOS development with SwiftUI and UIKit
- Native Android development with Jetpack Compose and Views
- App architecture, data and service integration, and platform capabilities
- Accessibility, testing, debugging, performance, security, release, and maintenance

These are areas for the catalog, not one all-purpose skill. Add each skill when it has a clear,
reusable workflow of its own.

## Available skills

| Area | Skill | What it helps with | Install name |
| --- | --- | --- | --- |
| Design | [Mobile App Design](skills/mobile-app-design/SKILL.md) | Design or redesign mobile screens and flows so they look specific to the product, not templated: one clear hero, checked against the rendered screen. | `mobile-app-design` |
| Design | [Mobile Motion](skills/mobile-motion/SKILL.md) | Pick and build SwiftUI and Compose animations by intent, with shared motion tokens, Reduce Motion, and haptics; audit existing motion. | `mobile-motion` |
| Design | [Mobile UI Polish](skills/mobile-ui-polish/SKILL.md) | Detail pass on screens whose layout already works: states, touch, numbers and locale, type, corners, edges, icons. | `mobile-ui-polish` |
| Maintenance | [Dev Disk Cleanup](skills/dev-disk-cleanup/SKILL.md) | Reclaim disk space on a macOS dev machine: merged worktrees, DerivedData, temp builds, simulators, and caches, with a confirmation before each deletion. | `dev-disk-cleanup` |

### External skills

Listed in the Claude Code marketplace but loaded from their authors' repositories. This repo does not
copy or redistribute them, and they update from upstream. Each entry loads only the skills named
here, not the whole upstream repo, to keep context small. Always-on cost is what the skill listing
adds to every session (measured with `claude plugin details`).

| Plugin | Skills | Source | License | Always-on |
| --- | --- | --- | --- | --- |
| `apple-hig` | Apple HIG reference, `/duo` | [justinwetch/HIGAgentSkills](https://github.com/justinwetch/HIGAgentSkills) (Apple-derived content noted in its `NOTICE`) | MIT | ~220 tok |
| `swiftui-expert` | `swiftui-expert-skill` | [AvdLee/SwiftUI-Agent-Skill](https://github.com/AvdLee/SwiftUI-Agent-Skill) | MIT | ~220 tok |
| `swift-concurrency` | `swift-concurrency` | [AvdLee/Swift-Concurrency-Agent-Skill](https://github.com/AvdLee/Swift-Concurrency-Agent-Skill) | MIT | ~70 tok |
| `swift-testing` | `swift-testing-expert` | [AvdLee/Swift-Testing-Agent-Skill](https://github.com/AvdLee/Swift-Testing-Agent-Skill) | MIT | ~100 tok |
| `android-compose` | `jetpack-compose-performance`, `adaptive` | [android/skills](https://github.com/android/skills) | Apache-2.0 | ~300 tok |
| `android-navigation-3` | `navigation-3` | android/skills | Apache-2.0 | ~105 tok |
| `android-edge-to-edge` | `edge-to-edge` | android/skills | Apache-2.0 | ~85 tok |
| `android-testing-setup` | `testing-setup` | android/skills | Apache-2.0 | ~60 tok |
| `android-agp-9-upgrade` | `agp-9-upgrade` | android/skills | Apache-2.0 | ~50 tok |
| `compose-kotlin` | `compose-animations`, `compose-component-design`, `compose-state-and-effects`, `compose-ui-testing-patterns`, `kotlin-concurrency-and-flow`, `kotlin-api-design` | [chrisbanes/skills](https://github.com/chrisbanes/skills) | Apache-2.0 | ~450 tok |
| `kotlin-tooling` (opt-in) | Java to Kotlin, KMP CocoaPods to SwiftPM, Kotlin/Native build performance | [Kotlin/kotlin-agent-skills](https://github.com/Kotlin/kotlin-agent-skills) | Apache-2.0 | ~295 tok |

Not listed, install from the source if you need them: [dpearson2699/swift-ios-skills](https://github.com/dpearson2699/swift-ios-skills)
for Apple framework coverage (PolyForm Perimeter license: install from its own marketplace, one
themed bundle at a time, never `all-ios-skills` plus bundles), and Apple's Xcode 27 skills
(`xcrun agent skills export ~/.agents/skills`, keep local).

Claude Code installs any of these with `/plugin install <plugin>@mobile-dev-skills`. Codex and Gemini
CLI: install from the upstream repo (for example `npx skills add <repo> --skill <name>`).

## Use the skills in an app repo

Agents pick a skill by matching the request against skill descriptions, and every installed skill's
description competes for a fixed share of context. Three things make the right skill fire:

1. **Install few skills, per project.** Copy [`templates/app-repo/.claude/settings.json`](templates/app-repo/.claude/settings.json)
   into the app repo and keep only the plugins that platform needs (an iOS-only app needs about
   1,000 tokens of always-on context; everything listed above is about 2,400). Do not also install
   overlapping skills at user level, and remove duplicate bundles: duplicates crowd out
   descriptions.
2. **Say which skill to use.** Copy [`templates/app-repo/AGENTS.md`](templates/app-repo/AGENTS.md)
   (a table of task → skill) and [`templates/app-repo/CLAUDE.md`](templates/app-repo/CLAUDE.md)
   (`@AGENTS.md`, so Claude Code reads the same table). Codex reads `AGENTS.md` directly; for Gemini
   CLI, link it as `GEMINI.md`. [`templates/app-repo/.claude/rules/mobile-skills.md`](templates/app-repo/.claude/rules/mobile-skills.md)
   adds a reminder only while Swift or Kotlin files are being edited.
3. **Install once per person.** Project settings register the marketplace after the folder is
   trusted, but plugins loaded from other repositories still need one install each:
   `claude plugin install <plugin>@mobile-dev-skills --scope project`.

`mobile-app-design` is the first focused listing, not the name or full scope of the marketplace.
Add more installable skills under `skills/<skill-name>/SKILL.md`. The installer lists available
skills and lets people choose one by name or from a menu.

## Install and update

Each skill is a plain `SKILL.md` folder, so it works in Claude Code, Codex, and Gemini CLI. Pick
the path for your tool. Plugin and extension installs update through that tool; the installer
script updates with `git pull` + `--update`.

### Claude Code (plugin marketplace)

```text
/plugin marketplace add prasadpamidi/mobile-dev-skills
/plugin install mobile-motion@mobile-dev-skills
```

Each skill is its own plugin, so install only the ones you want. Update with
`/plugin marketplace update mobile-dev-skills`, or turn on auto-update for the marketplace in `/plugin`.

### Codex (plugin marketplace)

```sh
codex plugin marketplace add prasadpamidi/mobile-dev-skills
```

Then run `codex`, open `/plugins`, and install `mobile-dev-skills` (all skills in one plugin).
Refresh with `codex plugin marketplace upgrade mobile-dev-skills`.

### Gemini CLI (extension)

```sh
gemini extensions install https://github.com/prasadpamidi/mobile-dev-skills
```

This installs all skills. Update with `gemini extensions update mobile-dev-skills`. For a single
skill: `gemini skills install https://github.com/prasadpamidi/mobile-dev-skills --path skills/mobile-motion`.

### Any agent (install script)

Clone this repository, then run:

```sh
./install.sh --skill mobile-motion
```

- `--target agents` installs to `~/.agents/skills/`, which Codex and Gemini CLI both read
  (`codex` and `gemini` are aliases). `--target claude` installs to `~/.claude/skills/`. The
  default, `all`, does both.
- `--scope project` installs into the current project's `.agents/skills/` / `.claude/skills/`.
- Omit `--skill` for a numbered picker. An existing copy is left alone unless you pass `--force`,
  which replaces it cleanly (files removed upstream are removed too).
- To update everything you installed this way:

  ```sh
  git pull && ./install.sh --update
  ```

  Copies installed before `--update` existed are skipped with a note; reinstall each once with
  `--force`.

### Skills CLI

```sh
npx skills add https://github.com/prasadpamidi/mobile-dev-skills --skill mobile-motion
```

## Evals

Each claim above comes from `claude plugin eval`, which runs every case with the plugin and again
without it, then reports the difference.

- **Trigger tests** (`evals/motion-*`, `polish-*`, `design-*`, `negative-*`): each skill fires on
  everyday wording and stays quiet on unrelated Swift and Gradle work.
- **Review quality** (`evals/review-macro-today`): an agent reviews
  [`fixtures/macro-today`](fixtures/macro-today), a small SwiftUI screen with 11 planted bugs. One
  grader per bug checks the review. The [answer key](fixtures/macro-today.answer-key.md) is never
  copied into the agent's workspace.
- **Fixes** (`evals/fix-macro-today`): the agent fixes the screen; graders read the edited files.
  Both arms currently pass every check, so this case does not yet separate them.
- **Redesign** (`evals/redesign-macro-today`): the agent redesigns the same screen and must build
  it. Graders check that it changed and which skill fired; the comparison above is judged from
  Simulator screenshots, not yet by an automated image grader.

Run them yourself (needs `claude` signed in on the command line; the review pass costs about $1.50
with the default judge):

```bash
claude plugin eval . --scaffold --allow-tools Edit Write --no-publish --max-cost-usd 10
```

## Add a skill

1. Create `skills/<skill-name>/SKILL.md` with the required `name` and `description` frontmatter.
2. Add only focused references, examples, or scripts that materially support that skill.
3. Add the skill to the table above and keep its attribution and license with the skill.
4. Confirm the root installer can discover it; do not rename its `name` field separately from its
   install name.
5. Add a plugin entry for it in `.claude-plugin/marketplace.json` and run `claude plugin validate .`.
6. Add trigger cases under `evals/` (a prompt that should, or should not, invoke the skill) and run
   `claude plugin eval . --ablation none --no-publish` (needs `claude` signed in on the command line).
7. On every release, bump `version` in `.claude-plugin/marketplace.json` (changed skills),
   `plugin.json`, and `gemini-extension.json` so plugin and extension updates pick it up.

## Licensing and attribution

Each skill carries its own attribution and license information. Check the skill's directory before
redistributing or combining its contents. The first skill adapts selected principles from
[Taste Skill by Leonxlnx](https://github.com/Leonxlnx/taste-skill) and includes its MIT notice. `mobile-ui-polish` adapts principles from Taste Skill,
[Jakub Krehel](https://github.com/jakubkrehel/make-interfaces-feel-better), and
[Emil Kowalski](https://github.com/emilkowalski/skills), with all three MIT notices in its `LICENSE`.

## Maintainers

Keep the collection focused on mobile app development. Prefer a new skill when it has a distinct job
and its own workflow; keep closely related notes together as references when they share the same goal.
