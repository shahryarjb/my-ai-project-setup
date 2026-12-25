# Sources

Where each file came from. C = [mishka_commerce](https://github.com/mishka-group/mishka_commerce) at `a0558e51`,
A = [mishka_automation](https://github.com/mishka-group/mishka_automation) at `0bf3ec67`,
H = [mishka_cms](https://github.com/mishka-group/mishka_cms) at `8474bfa`. "Generic wording" means general text already
written without any product's words, taken from the Mishka extensions as of 2026-12-25; most of it is C's word for word.

## Taken

| Here | From | Commit |
|---|---|---|
| `project/.claude/skills/` (all but those below) | C | `a0558e51` |
| `project/.claude/skills/mishka-code-design/` | C, with two general sentences restored from A | `a0558e51`, `0bf3ec67` |
| `project/.claude/skills/mishka-localize-image/` | C, with one sentence made product-free | `a0558e51` |
| `project/.claude/skills/domain-modeling/`, `verify/` | generic wording; `ADR-FORMAT.md` points to the ADR template | - |
| `project/AGENTS.md` | hard rules and loop of C and A, generic wording; sentences of A's rules 6, 9, 12, 14, 15, 20 added | `a0558e51`, `0bf3ec67` |
| `CLAUDE.md`, `GEMINI.md`, `.cursorrules`, copilot, `SECURITY.md`, `.tool-versions` | the same in C and A | `a0558e51` |
| `.claude/settings.json`, the git hook, `.githooks/pre-commit` | C | `a0558e51` |
| `.credo.exs`, `test/credo/`, `.ex_dna.exs`, `.dialyzer_ignore.exs`, `.sobelow-conf`, `.formatter.exs`, `REUSE.toml`, `LICENSES/` | C and A, generic wording | `a0558e51`, `0bf3ec67` |
| `.gitignore`, `.github/dependabot.yml`, `workflows/reuse.yml`, `workflows/dependency-submission.yml` | C | `a0558e51` |
| `.github/workflows/ci.yml` | a caller of H's shared `mishka-ci.yml@ci-v1` | `8474bfa` |
| `test/support/mix/tasks/` (credence, authorizers) | C's and A's tasks, generalised; the public actions are a `FIT` | `a0558e51` |
| `test/{{APP}}/agent_files_test.exs` | generic wording | - |
| `mix.exs.parts` | the shared parts of `mix.exs` of C and A | `a0558e51` |
| `docs/` (INDEX, REVIEW, contracts, guardrails, artifacts, adr) | C and A, generic wording; "what the first two rows do not hold" from A's guardrails | `a0558e51`, `0bf3ec67` |
| `docs/adr/adr-template.md` | the owner's template | - |
| `docs/agents/` (the guides that A or C has too) | the general sections of C and A, the fuller of the two where they say the same; names are placeholders or neutral; `insider.md` the same everywhere | `a0558e51`, `0bf3ec67` |
| `docs/agents/mail.md`, `import-export.md`, `visitor-pages.md`, `outside-calls.md`, `numbers.md`, `settings.md` | C's area guides `mail`, `io`, `storefront`, `extend`, `numbers`, `store` and `usage-rules/settings.md`: what holds for every extension. `custom` is in `guarded-struct.md` | `a0558e51` |
| `docs/agents/jobs-that-run-twice.md` | A's `docs/when-a-step-runs-twice.md`, with the idea of `docs/receipts.md` | `0bf3ec67` |
| `docs/agents/writing-a-plugin.md` | C's `docs/plugins/README.md` and `usage-rules.md`; A's `docs/plugin-in-one-page.md` | `a0558e51`, `0bf3ec67` |
| `docs/handoffs/README.md`, `GLOSSARY.md`, `usage-rules*`, `dependency-rules.md` | skeletons written from C and A | - |
| `FRICTION.md`, `TODO.md` | the rules of the two files, with an empty table | - |
| `reference/` | the AI files of A, C and H as they were; `reference/README.md` has the commits | - |
| `optional/commercial-license/`, `LICENSES/LicenseRef-Mishka-Commercial.txt` | the owner's own licence text, taken in at their word (2026-12-25) | - |
| `optional/.claude/skills/jido/`, `docs/agents/jido.md`, `rules/mcp-and-jido.md` | A (rules 9, 20, 21, 27, 28) | `0bf3ec67` |
| `optional/docs/agents/test-kit.md`, `money.md`, `test/credo/render_async.ex`, `rules/`, `masters.yml`, `beside-masters` | C; one kit paragraph from A | `a0558e51`, `0bf3ec67` |
| `decisions/` | rewritten from C's `docs/adr/`, each links its source | `a0558e51` |

## Where the repos differed

| What | Chosen | Why |
|---|---|---|
| mishka-code-design: A, C and H differ | C, plus A's two sentences | C is fullest and holds H's "read the docs" text; H's other lines are older |
| mishka-localize-image: A and C differ, H has none | C: an extension ships English only | newer decision; A's text about shipping filled languages is superseded |
| the `verify` skill: three different | the generic steps, products as `FIT` | each was about its own product |
| `.claude/settings.json` | C | the fullest deny list, plugins and hook |
| the git rule: C commits to `master`, A uses one PR | branch and PR; C's in `optional/rules/commits-to-master.md` | the PR rule is the skill's |
| REVIEW.md at the root in C and A | `docs/REVIEW.md` | the owner's rule |
| `.credo.exs`: C has `RenderAsync` | without it; in `optional/` | it needs the page test helper |
| CI: A has workflows of its own, C has `masters.yml` | the shared caller; `masters.yml` optional | one CI for all |
| `.formatter.exs` | one base, fitted per project | `import_deps` differs |

## Left out

| Path (in `git ls-files`) | Repo | Why |
|---|---|---|
| `lib/`, `priv/`, `config/`, `develop/`, `dev/` | A, C | product code, data, design and dev seeds |
| `test/` other than credo checks and mix tasks, `test/usage_rules/`, `test/scenarios/`, `test/outside_*` | A, C | product tests and the test kit's product parts |
| `documentation/dsls/` | A | generated cheat sheets of its own DSL |
| `runner/`, `scripts/` | A | its coding-agent runner and hub check |
| `docs/adr/` | A, C | product decisions, except the ones rewritten in `decisions/` (A's are all about its own engine and hub) |
| `docs/handoffs/`, `docs/plan/`, `docs/plugins/` (but its `README.md`), `docs/guides/`, `docs/artifacts/*/` | A, C | history, plans and product guides |
| `docs/*.md` of A (ai, bots, channels, coding, knowledge, mcp-hub, receipts, security reviews, the guides of its plugin kinds) | A | pages about Automation itself; two are lifted, above. All can be read in `reference/automation/docs/` |
| `docs/agents/` pages of areas (catalogue, carts, pay, engine, workflows and the like) | A, C | one product's areas; what holds for every extension is in the guides above. All can be read in `reference/` |
| `usage-rules.md`, `usage-rules/*` text | A, C | a product's own rules; skeletons are here |
| `README.md`, `CHANGELOG.md`, `LICENSE` | A, C | a product's own; a project writes them |
| `mix.exs`, `mix.lock` | A, C | only the shared parts, in `mix.exs.parts` |
| `.sobelow-skips` | a private extension, H | findings of one router |
| `REVIEW.md`, `GLOSSARY.md`, `SECURITY.md` text of one product | A, C | generic forms are here |
| the rows of `FRICTION.md` and `TODO.md` | A, C, H | each repo's own, never global: a row is true of one repo on one day. They are not in `reference/` either |
| `.github/workflows/` release, deps-bump, hex-audit, `mishka-*`, `scripts/`, `CI.md`, dependents list | H | the shared CI itself lives in H |
| `Dockerfile`, `.dockerignore`, `rel/`, `examples/`, `.igniter.exs` | H | the host's deploy and setup |
