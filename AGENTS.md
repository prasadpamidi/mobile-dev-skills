# Working in this repo

A catalog of Agent Skills for mobile development. Each skill is a folder under `skills/` with a
`SKILL.md` (frontmatter `name` and `description`) and optional `references/`.

- **Descriptions decide triggering.** Keep each `description` specific: what the skill does and the
  words a user would say. Every installed description costs context in every session.
- **No fixture-specific advice.** Skills must not mention the planted bugs in `fixtures/`; examples
  stay generic so evals measure the skill, not memorization.
- **Register new skills** in `.claude-plugin/marketplace.json` and `llms.txt`, and add a row to the
  README table. Run `claude plugin validate .`.
- **Measure changes.** Trigger and quality cases live in `evals/`. Run
  `claude plugin eval . --scaffold --allow-tools Edit Write --no-publish`; update
  `evals/reports/` and the scorecard (`python3 docs/showcase/build.py`) when results change.
- **Bump versions when skill content changes.** Installed copies update only when the version
  changes: raise the skill's `version` in `.claude-plugin/marketplace.json`, and the bundle version
  in `plugin.json` and `gemini-extension.json`. Listing-only edits need no bump.
- **Licensing.** Original work is MIT. Never copy text from external skills; point to them from the
  marketplace instead.
