# Project setup for AI agents

The files an agent works with in a Mishka CMS extension: rules, guides, skills, hooks, checks and decisions. This repo
is the source of truth: a rule changes here first, then in the projects.

## The tree

```
README.md  AGENTS.md  CLAUDE.md  SOURCES.md  REUSE.toml  LICENSES/
bin/         setup, check, files.tsv (how each file is held)
project/     what a project gets, at the same paths
  AGENTS.md CLAUDE.md GEMINI.md .cursorrules FRICTION.md GLOSSARY.md TODO.md SECURITY.md
  dependency-rules.md usage-rules.md usage-rules/ mix.exs.parts
  .claude/   settings, the git hook, 40 skills
  .githooks/ .github/ .credo.exs .ex_dna.exs .dialyzer_ignore.exs .sobelow-conf .formatter.exs REUSE.toml LICENSES/
  docs/      INDEX, REVIEW, contracts, guardrails, adr/, artifacts/, handoffs/, agents/
  test/      credo checks, the agent files test, the credence and authorizer tasks
optional/    only what some projects need
decisions/   11 decisions any Mishka CMS extension holds
reference/   the AI files of mishka_automation, mishka_commerce and mishka_cms as they were
```

**`project/` is copied, `reference/` is read.** `bin/setup` never touches `reference/`: it shows how a rule looks in a real
project, and a guide of `project/` names a file there, or in the public repo, where the example is a product's.

**`FRICTION.md` and `TODO.md` belong to each repo.** A project gets both with their rules and an empty table, and its agents fill
them. No row of one project is copied here or into another: a row is true of one repo on one day, and a lesson that holds for
every project becomes a line in a guide. So they are left out of `reference/` too.

## Placeholders

| Placeholder | Meaning | Example |
|---|---|---|
| `{{APP}}` | the OTP app | `mishka_x` |
| `{{MODULE}}` | the root module | `MishkaX` |
| `{{NAME}}` | the name a person reads | `Mishka X` |
| `{{AREA}}` | the short word of permissions, events and routes: the app without `mishka_` | `x` |

Where a paragraph is written per project, a line `<!-- FIT: what goes here -->` (`# FIT:` in code) stands.

## Start a new project

1. Make the package with Igniter (`project/docs/agents/generators.md`).
2. `bin/setup <folder> mishka_x MishkaX "Mishka X"`. It never overwrites a file; it lists the ones it kept.
3. Move the parts of `mix.exs.parts` into `mix.exs`, take the dependencies with `mix igniter.install`, delete the file.
4. Fill every FIT line: `grep -rn 'FIT:' <folder>`.
5. Take what applies from `optional/` and `decisions/`.
6. In the project: `git config core.hooksPath .githooks`, `MIX_ENV=dev mix usage_rules.sync --yes`, `mix ci`.

## Bring an old project up to date

1. `bin/check <folder>` names what is missing and which shared files differ. It changes nothing.
2. For a missing file, `bin/setup` adds it and keeps every file that exists.
3. For one that differs, compare them. A better general line in the project comes here first; then copy.
4. For a file fitted per project, compare the general parts by hand.

## How a rule changes

1. Change it in `project/` (or `optional/`) here, in words true of every project.
2. Add or change its line in `SOURCES.md` when it came from another repo.
3. Run the two commands above against each project and bring the change there in its own commit.

Never write the name, code, text or data of a private repo here: this repo is public.

## Every file

| File | How |
|---|---|
| `.claude/hooks/block-dangerous-git.sh` | copy as it is |
| `.claude/settings.json` | copy as it is |
| `.claude/skills/ask-matt/` | copy as it is |
| `.claude/skills/chief-of-staff/` | copy as it is |
| `.claude/skills/claude-handoff/` | copy as it is |
| `.claude/skills/code-review/` | copy as it is |
| `.claude/skills/codebase-design/` | copy as it is |
| `.claude/skills/diagnosing-bugs/` | copy as it is |
| `.claude/skills/domain-modeling/` | copy as it is |
| `.claude/skills/elixir/` | copy as it is |
| `.claude/skills/git-guardrails-claude-code/` | copy as it is |
| `.claude/skills/grill-me/` | copy as it is |
| `.claude/skills/grill-with-docs/` | copy as it is |
| `.claude/skills/grilling/` | copy as it is |
| `.claude/skills/handoff/` | copy as it is |
| `.claude/skills/implement-spec/` | copy as it is |
| `.claude/skills/implement/` | copy as it is |
| `.claude/skills/improve-codebase-architecture/` | copy as it is |
| `.claude/skills/loop-me/` | copy as it is |
| `.claude/skills/mishka-ci/` | copy as it is |
| `.claude/skills/mishka-code-design/` | copy as it is |
| `.claude/skills/mishka-localize-image/` | copy as it is |
| `.claude/skills/mishka-release/` | copy as it is |
| `.claude/skills/pr/` | copy as it is |
| `.claude/skills/prototype/` | copy as it is |
| `.claude/skills/research/` | copy as it is |
| `.claude/skills/retro/` | copy as it is |
| `.claude/skills/setup-matt-pocock-skills/` | copy as it is |
| `.claude/skills/tdd/` | copy as it is |
| `.claude/skills/teach/` | copy as it is |
| `.claude/skills/to-questionnaire/` | copy as it is |
| `.claude/skills/to-spec/` | copy as it is |
| `.claude/skills/to-tickets/` | copy as it is |
| `.claude/skills/triage/` | copy as it is |
| `.claude/skills/verify/` | fit to the project |
| `.claude/skills/wait-what/` | copy as it is |
| `.claude/skills/wayfinder/` | copy as it is |
| `.claude/skills/wizard/` | copy as it is |
| `.claude/skills/writing-beats/` | copy as it is |
| `.claude/skills/writing-for-agents/` | copy as it is |
| `.claude/skills/writing-fragments/` | copy as it is |
| `.claude/skills/writing-shape/` | copy as it is |
| `.credo.exs` | copy as it is |
| `.cursorrules` | copy as it is |
| `.dialyzer_ignore.exs` | fit to the project |
| `.ex_dna.exs` | copy as it is |
| `.formatter.exs` | fit to the project |
| `.githooks/pre-commit` | copy as it is |
| `.github/copilot-instructions.md` | copy as it is |
| `.github/dependabot.yml` | optional |
| `.github/workflows/ci.yml` | fit to the project |
| `.github/workflows/dependency-submission.yml` | copy as it is |
| `.github/workflows/reuse.yml` | copy as it is |
| `.gitignore` | fit to the project |
| `.sobelow-conf` | fit to the project |
| `.tool-versions` | copy as it is |
| `AGENTS.md` | fit to the project |
| `CLAUDE.md` | copy as it is |
| `dependency-rules.md` | fit to the project |
| `docs/adr/adr-template.md` | copy as it is |
| `docs/adr/README.md` | fit to the project |
| `docs/agents/admin-pages.md` | fit to the project |
| `docs/agents/ash.md` | fit to the project |
| `docs/agents/domain.md` | copy as it is |
| `docs/agents/events-and-plugins.md` | fit to the project |
| `docs/agents/extension-wiring.md` | fit to the project |
| `docs/agents/generators.md` | copy as it is |
| `docs/agents/guarded-struct.md` | fit to the project |
| `docs/agents/import-export.md` | fit to the project |
| `docs/agents/insider.md` | copy as it is |
| `docs/agents/issue-tracker.md` | fit to the project |
| `docs/agents/jobs-that-run-twice.md` | copy as it is |
| `docs/agents/mail.md` | fit to the project |
| `docs/agents/numbers.md` | fit to the project |
| `docs/agents/outside-calls.md` | fit to the project |
| `docs/agents/settings.md` | fit to the project |
| `docs/agents/tables-and-forms.md` | fit to the project |
| `docs/agents/testing.md` | fit to the project |
| `docs/agents/triage-labels.md` | fit to the project |
| `docs/agents/visitor-pages.md` | fit to the project |
| `docs/agents/words.md` | fit to the project |
| `docs/agents/working.md` | fit to the project |
| `docs/agents/writing-a-plugin.md` | fit to the project |
| `docs/artifacts/README.md` | copy as it is |
| `docs/contracts.md` | copy as it is |
| `docs/guardrails.md` | fit to the project |
| `docs/handoffs/README.md` | copy as it is |
| `docs/INDEX.md` | fit to the project |
| `docs/REVIEW.md` | fit to the project |
| `FRICTION.md` | fit to the project |
| `GEMINI.md` | copy as it is |
| `GLOSSARY.md` | fit to the project |
| `LICENSES/Apache-2.0.txt` | copy as it is |
| `LICENSES/MIT.txt` | copy as it is |
| `mix.exs.parts` | fit to the project |
| `REUSE.toml` | fit to the project |
| `SECURITY.md` | fit to the project |
| `test/credo/boolean_case.ex` | copy as it is |
| `test/credo/checks_test.exs` | copy as it is |
| `test/credo/comment_in_list.ex` | copy as it is |
| `test/credo/pipe_in_tuple.ex` | copy as it is |
| `test/support/mix/tasks/{{APP}}.authorizers.ex` | fit to the project |
| `test/support/mix/tasks/{{APP}}.credence.ex` | copy as it is |
| `test/{{APP}}/agent_files_test.exs` | copy as it is |
| `TODO.md` | fit to the project |
| `usage-rules.md` | fit to the project |
| `usage-rules/api.md` | fit to the project |
| `usage-rules/events.md` | fit to the project |
| `usage-rules/settings.md` | fit to the project |
| `reference/` | read, never copied |
| `optional/README.md` | optional |
| `optional/test/credo/render_async.ex` | optional |
| `optional/.claude/skills/jido/LICENSE-AGENTJIDO-SKILLS` | optional |
| `optional/.claude/skills/jido/SKILL.md` | optional |
| `optional/.claude/skills/jido/references/flows.md` | optional |
| `optional/.claude/skills/jido/references/doctor.md` | optional |
| `optional/.claude/skills/jido/references/composition.md` | optional |
| `optional/.claude/skills/jido/references/phoenix.md` | optional |
| `optional/.claude/skills/jido/references/system.md` | optional |
| `optional/.claude/skills/jido/references/run.md` | optional |
| `optional/.claude/skills/jido/references/signals.md` | optional |
| `optional/.claude/skills/jido/references/packages.md` | optional |
| `optional/.claude/skills/jido/references/author.md` | optional |
| `optional/.claude/skills/jido/references/actions.md` | optional |
| `optional/.claude/skills/jido/references/start.md` | optional |
| `optional/.claude/skills/jido/agents/openai.yaml` | optional |
| `optional/.claude/skills/jido/examples/triage/triage_test.exs` | optional |
| `optional/.claude/skills/jido/examples/triage/README.md` | optional |
| `optional/.claude/skills/jido/examples/triage/triage.exs` | optional |
| `optional/.claude/skills/jido/examples/counter/counter_test.exs` | optional |
| `optional/.claude/skills/jido/examples/counter/counter.exs` | optional |
| `optional/.claude/skills/jido/examples/counter/counter.json` | optional |
| `optional/.claude/skills/jido/examples/counter/README.md` | optional |
| `optional/.claude/skills/jido/scripts/doctor.exs` | optional |
| `optional/docs/agents/jido.md` | optional |
| `optional/docs/agents/test-kit.md` | optional |
| `optional/docs/agents/money.md` | optional |
| `optional/.github/workflows/masters.yml` | optional |
| `optional/.github/actions/beside-masters/action.yml` | optional |
| `optional/rules/commits-to-master.md` | optional |
| `optional/rules/mcp-and-jido.md` | optional |
| `optional/rules/money-and-payments.md` | optional |
| `optional/rules/design-folder.md` | optional |
