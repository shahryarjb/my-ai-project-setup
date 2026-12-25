# {{NAME}}: agent rules

`{{APP}}` is a Mishka CMS extension: <!-- FIT: two or three lines on what it does, its resources and its pages, and whether the repo is public or private -->

It is built like `mishka_blog` and `mishka_document`: plugin-only, wired through Mishka Installer, with its own Ash
domain and admin pages. No feature code goes into `mishka_cms_core`.

## Read first

1. **The `mishka-code-design` skill** (`.claude/skills/mishka-code-design/`), for every change, even a small one:
   `SKILL.md`, then the reference of what you touch.
2. **The hard rules** below.
3. **The guide of what you change**, in `docs/agents/`: <!-- FIT: the guides of this project's areas -->. `docs/INDEX.md` lists every
   page, with the decisions (`docs/adr/README.md`) and the handoffs.

**When the skill and this file disagree, follow the skill** and write the two lines in `FRICTION.md`, so one of them is
put right. A decision here that names the owner and a date stands over the skill.

Read these when the task gets there:

| Before you | Read |
|---|---|
| start a clone, a server or a browser check; write a TODO, a limit or a missing piece; end a task | `docs/agents/working.md` |
| start a new piece: which shipped code to copy | `docs/agents/working.md`, "Learn from the existing code" |
| write a word a person reads | `docs/agents/words.md` |
| format a number or a date; touch languages or translations | `.claude/skills/mishka-localize-image/SKILL.md` |
| add a dependency, a resource, a mix task, a macro or a DSL | `docs/agents/generators.md` |
| add a page, a route, a menu entry or a hook | `docs/agents/extension-wiring.md`, then `docs/agents/admin-pages.md` |
| change a table or a form | `docs/agents/tables-and-forms.md` |
| design data, a rule, a reaction or a job | `docs/agents/ash.md`, `docs/agents/guarded-struct.md` |
| add a switch or a number a site may change, or a form two people have open | `docs/agents/settings.md` |
| show a sum, a count over many rows or an overview card | `docs/agents/numbers.md` |
| show a visitor anything | `docs/agents/visitor-pages.md` |
| have an email sent | `docs/agents/mail.md` |
| take rows out as a file, or bring them in | `docs/agents/import-export.md` |
| keep a secret, hand out a key, call or tell anything outside | `docs/agents/outside-calls.md` |
| write a job that changes something | `docs/agents/jobs-that-run-twice.md` |
| write a test | `docs/agents/testing.md` |
| fire or add an event | `docs/agents/events-and-plugins.md`, `usage-rules/events.md` |
| write a plugin, or let another extension reach this one | `docs/agents/writing-a-plugin.md` |
| see a change working as a person would | `.claude/skills/verify/SKILL.md` |
| use a library | its usage rules, linked in `dependency-rules.md` |
| commit, open an issue or a PR, hand over | `docs/contracts.md` |
| review a change | `docs/REVIEW.md` |
| read, make or label an issue | `docs/agents/issue-tracker.md`, `docs/agents/triage-labels.md` |
| look for a word or a decision | `GLOSSARY.md`, `docs/adr/README.md` (`docs/agents/domain.md` says how) |
| watch a running node; meet a page that hangs, a job that stalls or a message that never comes | `docs/agents/insider.md` |
| touch a UI kit component | the usage rules of [Mishka Chelekom](https://github.com/mishka-group/mishka_chelekom/blob/master/usage-rules.md) |
| change the shared CI or release a package | `.claude/skills/mishka-ci/`, `.claude/skills/mishka-release/` |

Mishka CMS is the platform this runs on: read the host's `AGENTS.md`, `FRICTION.md` and `docs/`
(`mishka-group/mishka_cms`) before designing anything that touches the host. Where it and this file disagree, ask.

## Where a change goes

Every change is a commit on a branch with a pull request to `master`; **the owner merges**. Nothing is pushed to
`master` directly. `.claude/hooks/block-dangerous-git.sh` refuses `git push` from an agent's shell: leave the branch
committed and say so, and the owner (or a session the owner allows) pushes it and opens the PR.

Put each fix in the repo that owns the behaviour:

| The fix is in | Repo |
|---|---|
| <!-- FIT: what lives in this repo --> | this repo |
| tenants, accounts, settings, mail, the installer, kit and pages of the runtime | `mishka_cms_core` |
| events, hooks, plugin registration and order | `mishka_installer` |
| a gervaz table or form that cannot do the job | `mishka_gervaz` (a fix there, never a copy here) |
| the page builder that edits the site's pages | `mishka_cms_builder` |
| host wiring, JS bundling, dev config | `mishka_cms` |

When a fix needs another package's new release, that package is released first. An issue in a public repo names
nothing private.

## Run it

- The gate is `mix ci`; what each step catches is in `docs/guardrails.md`, and no rule a tool holds is repeated here. It passes before a branch is handed over.
- Once per clone: `git config core.hooksPath .githooks`.
- Tests need the generated schema once: `MIX_ENV=test mix ash.codegen setup`, then `mix test`. Never export `MIX_ENV`
  for `mix test` (`config/test.exs` says why).
- `mix.exs` uses a sibling checkout `../<name>` of a Mishka package when there is one, and its Hex release otherwise:
  know which one you compiled against.
- The owner's checkouts, port 4040 and the `mishka_cms_dev` database are the owner's test bench: agents read them
  only. Each agent works in its own clone or worktree, with its own `MIX_TEST_PARTITION`, database and port.
- Every link given to the owner uses `http://localhost:<port>`, never `127.0.0.1`.
- A worktree is removed only after its commits are proven to be elsewhere, so no work is lost.

## Tenants

The words are in `GLOSSARY.md`, the same as the host's.

- A record is **per site**: it carries `site_id`. <!-- FIT: what is unique per site -->
- A **master user** (no `site_id`) reads every site's rows through `master_*` actions, limited by its permissions;
  a full dashboard admin can do everything.
- A **site user** reads and writes only its own site's rows.
- A plugin, a job, an import, an export or an API call always acts with the acting user's site and permissions,
  never more.
- A site user who passes another site's tenant or names another site reads nothing.
- A **global record** (no `site_id`) is seen by every site next to its own rows and written only by a master user.
  <!-- FIT: whether this project has global records -->
- <!-- FIT: the actions a visitor or an outside service may run, each of which checks its caller itself -->

## Hard rules

The numbers are fixed: code, tests and docs name them. A rule is a duty for new code; where the code does not meet one
yet, `TODO.md` has the line.

**Migrations and resource snapshots are made and changed only by `mix ash.codegen <name>`, never by hand**: no file in
`priv/repo/migrations/` or `priv/resource_snapshots/` is written, edited or deleted, a generated one that looks wrong
included. A migration written by hand drifts from its snapshot, and the next codegen then writes a wrong one. Change the
resource and run it again; when that cannot fix it, stop and ask the owner. Here both folders are only the suite's database,
and gitignored. They run with `mix ash.migrate` or `mix ash.setup`; `.claude/settings.json` refuses edits to them.

1. **Think before coding**: state your assumptions; when a request can be read more than one way,
   ask instead of guessing; push back with reasons.
2. **Simplicity first**: no unrequested features, abstractions or configurability; if 200 lines could
   be 50, rewrite. Never cut validation, security or error handling to get there.
3. **Reuse before you write, mishka_cms_core first**: it is in every Mishka project and already has most helpers an
   extension needs (permissions, tenant and site checks, the admin site pick, settings, activity, notices, install, test
   factories, gettext, the admin UI adapter and components). Search it (`../mishka_cms_core` or `deps/mishka_cms_core`) before
   writing any helper; when it lacks a generic one, add it there, not here. Then Ash, AshOban, mishka_installer events, mishka_gervaz, guarded_struct, and
   `Phoenix.LiveView.JS` before a JS hook.
4. **Ash for everything**: data, rules and work live in Ash resources and actions (validations,
   changes, preparations, policies, calculations, aggregates, AshOban triggers). No Ecto query, no
   context module and no business logic in a LiveView when Ash can say it.
5. **Plugin-based everywhere**: <!-- FIT: the things of this project a plugin brings --> a list
   action, an export or import format, a report or a card on a page is a plugin on a Mishka Installer event, and every
   place another package may want to extend fires an event. {{NAME}} stays small: <!-- FIT: what never goes into it -->
6. **mishka_gervaz for every table and every form, no exception** (owner, 2026-12-21): declared in the resource's DSL, never
   a hand-written `<table>`, `<form>`, `<.form>` or input. When its look or shape cannot draw what the design shows, the
   answer is a custom adapter, template or field type **inside this repo**, still run by gervaz
   (`docs/agents/tables-and-forms.md`), never a page of its own markup. A visitor's form is a kit component. First read how the other Mishka extensions declare the same
   kind (`docs/agents/working.md`, "Learn from the existing code") and follow that shape. What gervaz cannot do and several
   extensions need goes into gervaz, on its one branch.
   When a list needs a shape the stock template cannot draw, write a custom template
   (`use MishkaGervaz.Table.Behaviours.Template`), as `MishkaBlogWeb.Templates.PostCard` does, not a hand-written page.
7. **Performance and safety first**: no `rescue`, `try` or `catch` on a path many users hit unless
   nothing else works; count the queries a change adds.
8. **Local-only stays local**: an extension linked for development, and its config lines, are never
   committed.
9. **Newest versions**: every dependency at its newest release. A pinned commit moves forward only in its own commit, after the newer one compiles and the suite
   passes.
10. **Private stays private**: <!-- FIT: public, private today and open source later, or private --> write every file,
    issue and commit as if it were public. A sibling extension in `__extensions/` that is not public on GitHub (check
    with `gh repo view`) is private: take its patterns, never its names, code, text, data or details, into this repo, its
    issues or commits. Mishka Automation is the exception: it is public, so its names, files and patterns may be cited
    here. In code it is still only an optional dependency.
11. **No secrets** in files, issues, commits or chat. <!-- FIT: the keys of this project --> are core `:secret`
    settings of the site, handed only to the client that uses them.
    **Nothing of a person is written down when code fails**: a failure is logged with what kind it is and where,
    never with `Exception.format`, `Exception.message` or an `inspect` of a value; the same goes for telemetry
    metadata, job arguments and the text a page shows about a plugin.
12. **Generate with Igniter, never by hand or with plain mix**: every project, dependency, resource,
    domain, migration and install step comes from an Igniter task, never `mix new`, `mix phx.new` alone or a hand
    edit of `mix.exs`. **Every mix command we ship is an `Igniter.Mix.Task`** (owner, 2026-12-21), never a bare
    `Mix.Task`; only a check that writes no file, such as a Credo or CI task, may be one, and it says why. Edit
    what the task wrote; never write a migration or a snapshot yourself. The task for each, and what to read
    before writing Igniter code: `docs/agents/generators.md`. The task also does the wiring a hand edit forgets.
13. **guarded_struct for every shape, in its advanced form**: every struct and map-shaped value, inside an Ash resource
    (`GuardedStruct.AshResource`, `auto_wire true`) or outside it; never `defstruct`, a hand-made `new/1` or several small
    modules for one shape. **The pattern of Mishka Automation with guarded_struct is always the preferred one** (owner,
    2026-12-22): one nested shape made through `builder/1` in place of several small struct modules, so files go away. Look for
    the option that says it before writing code. Which option, and where a shape belongs: `docs/agents/guarded-struct.md`,
    before declaring data.
14. **Read the newest docs first**: before writing Elixir, Phoenix, LiveView, Ash or any extension
    code, read the docs of the version in `mix.lock` (its usage rules,
    `mix usage_rules.search_docs <query> -p <package>`, hexdocs.pm). Never write an API from memory. The package's usage rules are in
    `deps/<package>/usage-rules.md` and `usage-rules/`.
15. **Spark DSLs are kept current before every commit.** A change to a DSL of ours is committed with its formatter
    entry, cheat sheet and doc links (the commands are in `docs/agents/generators.md`), and `mix ci` checks them. The
    commit that adds the first DSL adds those steps to `mix ci`.
16. **Every macro is a Spark DSL, an Ash extension when it can be** (owner, 2026-12-21: in every place that
    needs one): a DSL, a `use` that writes code
    or any `defmacro` that declares something is built with Spark (`Spark.Dsl`,
    `Spark.Dsl.Extension`: sections, entities, transformers, verifiers, an `Info` module), never
    hand-written macros. When it configures a resource or a domain, make it an Ash extension
    (`extensions: [...]`), as `GuardedStruct.AshResource` and `MishkaGervaz.Resource` are. Plain
    `defmacro` stays only where Spark has no place (an `ExUnit.CaseTemplate`, a one-line guard).
    Then rule 15 applies.
<!-- REUSE-IgnoreStart -->
17. **Apache-2.0 and REUSE**: every new source file starts with the SPDX header `mix.exs` has; a file that cannot carry one is
    listed in `REUSE.toml`. `reuse lint` passes before a push. `CHANGELOG.md` says only `- Initial version` under 0.0.1;
    from 0.0.2 on, every change a user sees gets a line.
<!-- REUSE-IgnoreEnd -->
18. **Every word a person reads goes through gettext, the CMS's way**: the backend is the core's,
    `MishkaCmsCore.Gettext`; this repo has no backend and no gettext catalogue of its own. No literal string in a
    template, a flash or a notice, and never `inspect/1` or an exception's text for a refusal: it is a translated
    sentence. Messages are MessageFormat 2; text that is stored or leaves a page is
    `MishkaCmsCore.Localized.plain/3`; a permission name is written whole. **An extension brings
    English alone**: no text in another language in `lib` or `priv`.
    The site translates it: a visitor's words on the CMS page Translations, the rest in its own catalogue, gathered by
    `mix mishka_cms_core.gettext.collect`. <!-- FIT: keep this sentence only when the repo is private: --> This repo is private, so never pass its path to `mix mishka_cms_core.gettext.extensions`: it writes our messages into the core's public
    `.pot` files. Placeholders, plurals, stored text, permission names and other processes. The way for each kind of text: `docs/agents/words.md`.
19. **The code style is the `mishka-code-design` skill, always**: its `SKILL.md` and the reference for the area, before
    writing or changing any Elixir here, even a small fix. No comment stands inside a function, a list or above a `defp`: a
    name or a `@doc` says it. An old comment is put right when its code changes anyway, not in a sweep. The skill is a copy of
    the shared one and holds everything of the core's and the other extensions'; when a newer copy lands in any public Mishka repo, bring it here in its own commit, with no
    private repository named.
20. **Telemetry wherever it helps, the mishka_installer way**: every step a person or an operator may want to watch, count
    or alert on emits a `:telemetry` event, a span for work that takes time and an event for a moment, so others build their
    own tools on it. Names are `[:mishka_cms, :{{AREA}}_<area>, …]`; metadata names the subject and the cause, never a secret,
    a body or personal data; the moduledoc of the emitting module lists it under "Telemetry", and a test attaches to it. A new
    feature without its events is not finished. How: the skill, `references/telemetry.md`. Work that takes time is a job, a piece, a request or a publish; a moment
    is a wait opened, a plugin refused or a limit reached.
21. **The Ash ecosystem first, checked deeply in the newest docs**: before designing data, rules, reactions, history or
    jobs, read the newest docs of Ash and its extensions on hexdocs and the Ash blog (<https://ash-hq.org/blog>), where new
    features land first. Use what they offer before writing it; when it does not fit, write why in `docs/agents/ash.md`, with
    the date and the version. This repo is always multi-tenant (`site_id`, attribute strategy), versioned (AshPaperTrail) and event-based, so the
    ecosystem's pieces for those come first: AshOban, AshPaperTrail, AshArchival, AshStateMachine, AshEvents. A resource that
    reacts to another resource's action does it by a signal, never by an `after_action` that calls the other domain; another
    extension extends us by mishka_installer events, never by our signals. "The state at a past time" and "a change that takes
    effect later" are a temporal resource first. Both, with their limits: `docs/agents/ash.md`.
22. **Ash's newest features are re-checked at every Ash bump**: when `mix.lock` moves Ash or an
    Ash extension, read its CHANGELOG and the blog since the last version, and update
    `docs/agents/ash.md` with what we now use or why we do not yet.
23. **Read the library's source before writing a helper for it**: before any helper, wrapper, query, worker, check or plugin
    around a library, look in `deps/<pkg>` and its companions (Oban Web and Oban's plugins for Oban, the Ash extensions and their guides for Ash, Phoenix, LiveView, Req)
    for what already does it. When it exists, call it. When it does not, take the shape of how they solved the nearest problem,
    so ours reads like theirs. The commit or the handoff names what you checked (`deps/oban/lib/oban/...`).
24. **One copy of each helper, in the closest folder of its callers**: a function written the same way in two modules moves
    to `_helpers.ex` of the closest folder that holds every caller (`{{MODULE}}.Accounts.Helpers`), and once that holds two
    topics or passes about 150 lines, to `__helpers/<topic>.ex` in its place (`{{MODULE}}.Helpers.Secret`). A folder has one
    or the other, never both. Helpers are pure, with `@doc`, `@spec` and a test at the mirrored path. The full rules: the
    skill, `references/structure.md`.
25. **Every site is isolated by `site_id`**: attribute multitenancy on a private `site_id`, and one policy rule per
    permission area. A master reads all sites through `master_*` actions and changes one site; every form works for a
    master (with a site choice) and for a site admin. The tenant test covers a resource from its first commit. A site's
    keys are never used for another. A tenant narrows only what an action reads: a query from `data_layer_query` names
    its site in the filter (`site_id == ^site_id`), and each such report has a test with two sites.
    **What a visitor is not shown, no answer tells**: a filter, a sort, a relationship or a count gives a hidden value
    away too, and Ash does not hold one that goes through a relationship to the field policies at its end. Before a
    resource gets a `public_` or `my_` read, or is reached from one: `docs/agents/ash.md`, "What a visitor is not shown".
26. **Event names follow one rule** and are written once: `{{AREA}}:<page>:<place>` is a place on a page a plugin
    fills, `{{AREA}}:<record>:before_<verb>` runs before {{NAME}} does something and its answer is read, and a
    past tense (`{{AREA}}:record:published`) tells what happened, nothing is read back. A `before_` point that
    cannot run, raises or runs out of time refuses the action: a failing plugin is never the same as no plugin. A plugin
    that is off leaves no part on any page. Every event a plugin can hear is named in `usage-rules/events.md` in the
    commit that fires it.
27. **A status changes only through an action**, and each action says what it changes from.
28. **A final action has no Undo**: an email sent, an erase, a key revoked. <!-- FIT: the other final actions of this project --> Its confirm
    says "This cannot be taken back.", and its toast offers no Undo. A change that can be taken back has an Undo, and
    that Undo takes back only its own change.
29. **AI only through Mishka Automation**: {{NAME}} names a job (`{{AREA}}.draft_text`) and gets back a draft
    that a person accepts; it never names a model and never lets one change a record. Automation is an optional
    dependency: {{NAME}} compiles and runs without it, and where it is off for a site nothing of it shows.
30. **Use what the CMS has** the log is Activity, notices go through
    `MishkaCmsCore.Notify.deliver/2`, emails through `MishkaCmsCore.Mail`, the Overview cards are
    `MishkaCmsCore.Dashboard.Widget` widgets, people and permissions are the CMS's. A public page is
    kit components on an installer-made CMS page, never a public LiveView nor a controller that
    draws HTML (every page a visitor sees is a page of the site).
31. **The same answer for everybody**: nothing a visitor can reach says whether something hidden exists. <!-- FIT: what that is, such as an address on a list -->

## The loop

1. Do what was asked. Other useful work you see is listed at the end of your report and left alone.
2. Before acting, read the state as text: the server log, page text, the browser console. Not
   screenshots first.
3. After acting, prove it independently: a test written from the requirement that goes red with the
   fix taken out and green with it back, or a review by someone who is not the author (`/code-review`).
   When a result surprises you, re-check your own steps first; suspect the tool or the browser last.
4. Check what another agent reports, in the code or by running it, before you act on it.
5. Every guess or missing tool is a row in `FRICTION.md`. A stage ends with no `open` row there: each
   one closed as a check, a rule, a helper or a decision.

## Testing

- Run the tests of what you changed while you work, then the full gate, `mix ci`, once at the end and
  before the push. Run a test that passed, or a benchmark, again only when something under it changed or
  you are asked: it costs minutes and tells nothing new.
- For a migration, money, a permission, site isolation, or a bug that is hard to repeat, check as much as
  it needs: there a miss costs more than the time.
- A feature comes with the test structure that helps build it (a kit in `lib/`, contract cases per plugin
  kind, stand-ins for outside services, and `Igniter.Test` for every mix task), not only tests of its
  output.
- No sleeps, retries or longer timeouts: wait on messages and telemetry. `async: true` unless the test
  changes something every test sees.
- Run `mix test --slowest 10` once on what changed; a slow test is found, its cause named and refactored
  before the commit.
- A fresh clone has no migrations: `MIX_ENV=test mix ash.codegen setup` first. Each clone runs with its
  own `MIX_TEST_PARTITION`, since two suites on one database break each other.
- Every control has a `data-testid`.
- **"e2e" means the owner's Chrome, not Playwright**: `docs/agents/working.md`, "A browser check".
- **The truth test**: a stage that talks to an outside service is called done only after its flow ran once
  against that service's test side.
- When a page hangs, a job stalls or a test waits on a message that never comes, watch the running node
  before guessing: `docs/agents/insider.md`.

## Commits and the end of a task

The exact shapes are in `docs/contracts.md`; read it before the first commit.

- The plan is the issues of this repo: read the open ones before starting, and name them in commits and PRs
  (`Fixes #N`, `Part of #N`). Research goes on the issue as a comment. Every issue and PR carries its labels,
  its version's milestone and what blocks it.
- One open PR per repo; a new task is a commit in it. Commits are `type(scope): what the code now does`,
  staged by path. Never amend, force-push or rebase what is pushed: others build on it.
- Branches are pushed; `master` changes only through a PR, and nobody force-pushes. The git hook refuses
  every push an agent makes: hand a refused command to the owner, never try another spelling.
- Only the owner merges, releases or deploys.
- A gap is a limit, a missing piece or a TODO written anywhere. The commit that writes one adds its
  `TODO.md` line with the issue's link; the commit that fixes it removes the line and updates every place
  that names it (`docs/agents/working.md`, "Known gaps").

## Task end

Commits, the check results, the guesses (rows in `FRICTION.md`), what is left, and a handoff
`docs/handoffs/YYYY-MM-DD-<task-slug>.md` written with the `writing-for-agents` skill. There is no
root handoff file: the newest file in `docs/handoffs/` is the handoff.

Before the handoff: the list of `docs/contracts.md`, "Landing", is done, CI green on the last pushed
commit, the branch not behind `master`, and every clone clean and pushed.
