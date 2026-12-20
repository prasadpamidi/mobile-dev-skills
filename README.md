# Mobile Dev Skills

A modular marketplace of portable Agent Skills for the full mobile app development lifecycle. The
collection is broad; each installable skill has a focused job, so people can pick only what they
need. Skills use the shared `SKILL.md` format and work with Codex and Claude Code.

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
| Design | [Mobile App Design](skills/mobile-app-design/SKILL.md) | Design, implement, redesign, and review mobile screens and flows with native platform behavior in mind. | `mobile-app-design` |
| Design | [Mobile Motion](skills/mobile-motion/SKILL.md) | Pick and build SwiftUI and Compose animations by intent, with shared motion tokens, Reduce Motion, and haptics; audit existing motion. | `mobile-motion` |
| Design | [Mobile UI Polish](skills/mobile-ui-polish/SKILL.md) | Polish and review the details of native screens (states, touch, type, numbers, corners, edges, icons) so they feel deliberate, not generic. | `mobile-ui-polish` |
| Maintenance | [Dev Disk Cleanup](skills/dev-disk-cleanup/SKILL.md) | Reclaim disk space on a macOS dev machine: merged worktrees, DerivedData, temp builds, simulators, and caches, with a confirmation before each deletion. | `dev-disk-cleanup` |

### External skills

Listed in the Claude Code marketplace but installed from their authors' repositories. This repo
does not copy or redistribute them, and they update from upstream.

| Area | Skill | What it helps with | Source |
| --- | --- | --- | --- |
| Design | Apple HIG (`apple-hig`) | Apple Human Interface Guidelines reference for agents: component specs, measurements, platform conventions, and an iPhone Duo workflow. By Justin Wetch; MIT for its own code, with Apple-derived content noted in its `NOTICE`. | [justinwetch/HIGAgentSkills](https://github.com/justinwetch/HIGAgentSkills) |

Claude Code: `/plugin install apple-hig@mobile-dev-skills`. Codex and Gemini CLI: follow the
upstream README (for example, clone it into `~/.agents/skills/apple-hig` and `git pull` to update).
`mobile-app-design` and `mobile-ui-polish` use it for exact Apple specs when it is installed.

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

## Add a skill

1. Create `skills/<skill-name>/SKILL.md` with the required `name` and `description` frontmatter.
2. Add only focused references, examples, or scripts that materially support that skill.
3. Add the skill to the table above and keep its attribution and license with the skill.
4. Confirm the root installer can discover it; do not rename its `name` field separately from its
   install name.
5. Add a plugin entry for it in `.claude-plugin/marketplace.json` and run `claude plugin validate .`.
6. On every release, bump `version` in `.claude-plugin/marketplace.json` (changed skills),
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
