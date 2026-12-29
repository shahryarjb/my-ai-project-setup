# Guardrails

The full gate is `mix ci` (it runs in the test env; the steps are the `ci` alias of `mix.exs`). CI on GitHub
(`.github/workflows/ci.yml`) runs the same steps as separate jobs through the shared Mishka workflow (see
`.claude/skills/mishka-ci/`). <!-- FIT: read the inputs of ci.yml and say which steps only `mix ci` runs --> No rule a tool holds is repeated in `AGENTS.md`.

One-time per clone: `git config core.hooksPath .githooks`.

| Step | Tool | Catches |
|---|---|---|
| Dangerous git | `.claude/hooks/block-dangerous-git.sh` | push, hard reset, clean, forced branch delete by an agent. It matches text: the rule is what holds |
| Not to be undone | `permissions` in `.claude/settings.json` | a forced push, a lost stash, a Hex release, an edit of a generated migration, a read of a `.env` file; a PR merge asks |
| Commit hook | `.githooks/pre-commit` | format and `credo --strict` on staged files; `mix erlfmt --check` on staged Erlang files, which `mix ci` does not run |
| Push hook | `.githooks/pre-push` | says how far the branch is behind `master`, and that code changed with no test; it never stops a push |
| Fresh releases | `hex: [cooldown: "7d"]` in `mix.exs` (Hex 2.5.2+) | a package version published in the last week, until it is reviewed |
| Audit | `mix hex.audit`, `mix deps.audit`, `mix deps.unlock --check-unused` | retired or vulnerable packages, unused locks |
| Compile | `mix compile --warnings-as-errors` | every warning |
| Format | `mix format --check-formatted` | style drift |
| Spark DSL | `mix spark.formatter --check`, `mix spark.cheat_sheets --check` (in `mix ci` once this repo defines a DSL) | stale `locals_without_parens`, stale DSL cheat sheets |
| Lint | `mix credo --strict` (with `ex_slop` and `jump_credo_checks`, `.credo.exs`) | bugs, smells, patterns written by habit |
| Patterns | `mix {{APP}}.credence` (`test/support/mix/tasks/`) | code that works but is written the slow or roundabout way |
| Authorizers | `mix {{APP}}.authorizers` (`test/support/mix/tasks/`) | a resource, or an action of one, that no policy guards |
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
<!-- FIT: the checks of this project: one site never sees another, no answer tells a visitor what is hidden, ... -->

## Checks worth having here

Each one stands in a sibling extension: copy its shape when this project has what it guards, and give it a line in the table
above. Paths are of the public repos.

| Check | See | Catches |
|---|---|---|
| One site never sees another | `mishka_commerce/test/mishka_commerce/tenant_test.exs`, `mishka_automation/test/mishka_automation/cross_site_test.exs` | for every resource of the domain: a read, a count or a get that answers a row of another site; a create or update that names another site's record; a master who does not see both on All sites |
| No answer tells a visitor what is hidden | `mishka_commerce/test/mishka_commerce/visitor_leaks_test.exs` | in every resource a visitor's read reaches: a relationship to hidden fields that can be filtered or sorted through; a hidden or sensitive field that can be asked about; a field only a `select` keeps back; a public aggregate over rows that person may not read. A visitor's filters and sorts, JSON:API's too, are sent and must be refused |
| Every resource has its authorizer | `mishka_commerce/test/mishka_commerce/authorizers_test.exs` | a resource with no policies; a `system_` action a person passes |
| The schema is what the resources say | `mishka_commerce/test/mishka_commerce_test.exs` | a table or a column that drifted from its resource; a job in a queue the extension does not declare |
| A failure is written down with nothing of a person | `mishka_commerce/test/mishka_commerce/safe_failures_test.exs` | an exception's message or an `inspect` in a log, outside the one module that logs failures |
| A plugin runs only through the runner | the same file | a `Hook.call` on an event of ours, or on a computed name |
| A map with known keys is a guarded_struct | `mishka_commerce/test/mishka_commerce/code_design_test.exs` | an attribute of type `:map` that no `guardedstruct` checks, and a `defstruct`, outside the exceptions named there |
| The code follows the design skill | the same file | a telemetry event outside `[:mishka_cms, :{{AREA}}_<area>]`; `Ecto.Query` or `authorize?: false` in `{{APP}}_web`; `validate present([a, b])`; a text in another language than English; a query of `data_layer_query` that names no site; a new comment above a `defp` (a file counts the old ones, and only gets shorter) |
| Every table and form is mishka_gervaz's | `mishka_commerce/test/mishka_commerce_web/no_hand_markup_test.exs` | a `<table>`, `<form>`, `<.form>` or `<input>` written by hand outside the adapter, templates and field types |
| Every page mounts gervaz | `mishka_commerce/test/mishka_commerce_web/routes_test.exs` | an admin route whose page has no gervaz table or form and does not say why |
| A table shows and runs no more than gervaz allows | `mishka_commerce/test/mishka_commerce_web/templates/gate_test.exs` | a column, filter, action or field shown to who may not see it; a hidden action run by an event sent by hand; a table without the gate |
| The menu is the one of the plan | `mishka_commerce/test/mishka_commerce/areas_test.exs` | an entry under another parent, in another order, or a page with none |
| A permission name is written whole | `mishka_automation/test/mishka_automation/permission_names_test.exs` | a name glued from pieces, which no search finds |
| A notice reaches the right people | `mishka_automation/test/mishka_automation/decisions/card_notices_test.exs` | a notice that misses one of the people it is for (by name, role or permission), or reaches someone else or someone of another site |
| A `# TODO` has its line | `mishka_automation/test/mishka_automation/todo_lines_test.exs` | a gap nobody tracks |
| Every plugin point is probed | `mishka_automation/test/mishka_automation/plugin_points_test.exs` | an event nothing fires, or whose answer nobody reads |
