# Guardrails

<!-- FIT: keep only the rows of what this repo has today; the rest is a line of TODO.md -->

The full gate is `mix ci` (it runs in the test env; the steps are the `ci` alias of `mix.exs`). CI on GitHub
(`.github/workflows/ci.yml`) runs the same steps as separate jobs through the shared Mishka workflow (see
`.claude/skills/mishka-ci/`). <!-- FIT: read the inputs of ci.yml and say which steps only `mix ci` runs --> No rule a tool holds is repeated in `AGENTS.md`.

One-time per clone: `git config core.hooksPath .githooks`.

| Step | Tool | Catches |
|---|---|---|
| Dangerous git | `.claude/hooks/block-dangerous-git.sh` | push, hard reset, clean, forced branch delete by an agent. It matches text: the rule is what holds |
| Not to be undone | `permissions` in `.claude/settings.json` | a forced push, a lost stash, a Hex release, a read of a `.env` file; a PR merge asks |
| Commit hook | `.githooks/pre-commit` | format and `credo --strict` on staged files; `mix erlfmt --check` on staged Erlang files, which `mix ci` does not run |
| Push hook | `.githooks/pre-push` | says how far the branch is behind `master`, and that code changed with no test; it never stops a push |
| Fresh releases | `hex: [cooldown: "7d"]` in `mix.exs` (Hex 2.5.2+) | a package version published in the last week, until it is reviewed |
| Audit | `mix hex.audit`, `mix deps.audit`, `mix deps.unlock --check-unused` | retired or vulnerable packages, unused locks |
| Compile | `mix compile --warnings-as-errors` | every warning |
| Format | `mix format --check-formatted` | style drift |
| Spark DSL | `mix spark.formatter --check`, `mix spark.cheat_sheets --check` (in `mix ci` once this repo defines a DSL) | stale `locals_without_parens`, stale DSL cheat sheets |
| Lint | `mix credo --strict` (with `ex_slop` and `jump_credo_checks`, `.credo.exs`) | bugs, smells, patterns written by habit |
| Patterns | `mix {{APP}}.credence` (`test/support/mix/tasks/`) | code that works but is written the slow or roundabout way |
| Security | `mix sobelow --config` (`.sobelow-conf`) | unsafe code and config |
| Types | `mix dialyzer` (exceptions in `.dialyzer_ignore.exs`, each with its reason) | wrong shapes |
| Copies | `mix ex_dna --max-clones 0` | copied code |
| Tests | `mix test --warnings-as-errors` | behaviour |
| Licenses | `reuse lint` (`.github/workflows/reuse.yml`) | a file with no SPDX header or entry |

**What the first two rows do not hold.** Both match the text of a command, not what it does: a script, an
alias or `git -C <dir> push --force` passes, and an `Edit`
rule does not see a program that writes the file itself, nor a `Read` rule a `grep -r` or a script that prints it. They stop a slip. What must hold whoever runs
it needs branch protection on GitHub. A command that is refused goes to the owner, never to another
spelling. The settings count only in a session started at the root of this repo.

## Project checks

Rules no general tool knows become tests here. A `FRICTION.md` row seen twice becomes one.

| Check | Where | Catches |
|---|---|---|
| The files for agents are true | `test/{{APP}}/agent_files_test.exs` | a hard rule taken out, renamed or renumbered; a page under `docs/` the index cannot reach, an ADR missing from the list or a heading, a number used twice, a link or path to nothing; `AGENTS.md` over 2,600 words, a page of `docs/principles/` over 600 or without its line |
| The style of the design skill | `test/credo/`, in `mix credo --strict` | a pipeline inside a tuple; a comment inside a list or a map; a `case` on true and false |
<!-- FIT: the checks of this library -->
