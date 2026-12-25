# Testing

`mix test` (the alias runs `ash.setup` first). The harness is in `test/support/`.

<!-- FIT: a table of the harness modules and what each gives -->

- Jobs are manual: drain them. No sleeps or retries.
- A tenant change is tested with two sites; a permission change with someone who lacks it.
- A plugin test registers a probe; one left in Mnesia is swept at boot by the test helper.
- CI runs its partitions each on its own database (`MIX_TEST_PARTITION`).
- `config/test.exs` sends email to the test mailbox and every outside service to `Req.Test`.

- Every control has a `data-testid`.
- When a page hangs, a job stalls or a test waits on a message that never comes, watch the running node
  before guessing: [insider.md](insider.md), or [recon.md](recon.md) for one question.

## A structure that helps build the feature

A feature comes with the test structure that helps build it (a kit in `lib/`, contract cases per plugin
kind, stand-ins for outside services, and `Igniter.Test` for every mix task), not only tests of its
output.

Tests here are not a check of one output after the fact. Each feature comes with the test structure
that makes it easy to build, change and prove: a test kit, contract cases, stand-ins and fixtures,
as Mishka Pay and Igniter do. This page is why, and the rules. How a test waits, stays async and is proved is in the
`mishka-code-design` skill, `references/testing.md`.

## Learn from

| Pattern | Where | What to copy |
|---|---|---|
| A test kit shipped in `lib/` for the package and for every project that uses it | `mishka_pay/lib/mishka_pay/test.ex` (`MishkaPay.Test`) | `setup!/0` in `test_helper.exs`; `start_plugin!/1`, `await_plugin!/1` (waits on mishka_installer's message, never sleeps); `put_keys/3`, `stub_http/1` per test process through `$callers`, so tests stay `async: true`; `sweep!/1` to clean what a killed run left |
| A contract case every plugin passes, ours and a project's | `mishka_pay/lib/mishka_pay/provider_case.ex` (`use MishkaPay.ProviderCase, provider: …`) | one `use` line runs the whole contract; each stage adds its operations' contract to the case |
| Stand-ins for outside services | `mishka_pay/lib/mishka_pay/__test/` (`MishkaPay.Test.PayPal`), `mishka_pay/test/support/stripe/stripe_mock.ex` | answer as the real service does, with no keys and no network; live tests run only when their key is set (tags excluded in `test_helper.exs`) |
| Test resources and plugins | `mishka_pay/test/support/` (`ash/`, `providers/`, `listeners/`, `gates/`, `credentials/`) | small real Ash resources and plugins made for tests, a `DataCase` with the SQL sandbox |
| Testing a mix task or installer | `mishka_pay/test/mix/tasks/mishka_pay.install_test.exs`, Igniter's `Igniter.Test` (https://igniter.hexdocs.pm/Igniter.Test.html) | `phx_test_project()` / `test_project()`, `assert_creates/2`, `assert_has_patch/3`, `assert_unchanged/1`; run twice, assert nothing changes; all `async: true`, no files written |

## Learn how Igniter built its own test framework, and build ours the same way

Igniter did not test its tasks by their output files. It made a test framework for itself,
`Igniter.Test` (source: `deps/igniter/lib/igniter/test.ex`, docs:
https://igniter.hexdocs.pm/Igniter.Test.html), and every Igniter task is tested with it. Read the
source before writing our kit. What it does, and what ours copies:

| Igniter.Test | What it gives | The shape for ours (`{{MODULE}}.Test`) |
|---|---|---|
| `test_project(files: …)`, `phx_test_project()` | a whole project in memory, nothing on disk, `async: true` | one call that makes a site, its actors, its plugins and a few rows in the sandbox |
| every assertion takes the igniter and returns it | tests read as one pipe | create, publish, sync, assert each, in one pipe |
| `assert_creates`, `assert_has_patch`, `assert_moves`, `assert_rms`, `refute_creates`, `assert_unchanged` | assert on the effect, as a diff, not on the whole output | assert on rows, mail, jobs and events, not on a whole struct |
| `assert_has_notice`, `assert_has_warning`, `assert_has_issue`, `assert_has_task` | what the task told the user and queued | what the site was told, what was refused and why, which job was queued |
| `apply_igniter/1` | carry the result into the next step of the test | go on from the rows, as after a restart |
| `diff/1`, `puts_diff/1` | show what changed when a test fails | the story of a record as text, line by line |
| run twice, `assert_unchanged` | proves the task is idempotent | the same webhook twice makes one change |

Names to start from, as mishka_automation planned them; the shape is the rule: an
in-memory world, pipeable assertions on effects, a text view for failures.

```elixir
test_world(sites: [:one], plugins: [MyPlugin])
|> run!(record)
|> assert_step(:fetch, :ok)
|> assert_notified(:owner)
|> assert_refused("reason")
|> assert_enqueued(:send)
```

`continue!/1` goes on from the rows, as after a restart, and `puts_journal/1` prints the record as text, step by step.

## The structure

```
lib/{{APP}}/test/case.ex            use {{MODULE}}.Test.Case: the sandbox, the imports of the factory and
                                    the helpers, plug_in/2,3, stub_net/1, watch_telemetry/1, queries/1
lib/{{APP}}/test/plugin_case.ex     use {{MODULE}}.Test.PluginCase, plugin: ...: the contract of a plugin
lib/{{APP}}/test/<kind>_case.ex     the contract every plugin of one kind passes
lib/{{APP}}/test/factory.ex         create_<thing>!/2, through the resource's own action
lib/{{APP}}/test/<area>.ex          an area's verbs: plain functions, no shared file changes
lib/{{APP}}/dev/generator.ex        {{MODULE}}.Dev.Generator (Ash.Generator), one generator a resource
test/support/                       the test host (router, endpoint, ConnCase, DataCase)
test/support/hooks/                 {{MODULE}}.Test.Hooks.*: test hooks, swept at boot
test/{{APP}}/                       one file per module or behaviour
```

The kit lives in `lib/` so a site's own plugin is tested the same way, and compiles outside the test
environment (it needs only ExUnit and the core's `MishkaCmsCore.Test.Factory`). A test hook is named
`{{MODULE}}.Test.Hooks.<Name>` (a shared one in its own file, `test/support/hooks/<name>.ex`), so
`test_helper.exs` sweeps the ones a killed run left registered. Every test `use`s
`{{MODULE}}.Test.Case` (a page test `{{MODULE}}.ConnCase`, built on it), so the kit an
outside project uses is the one this suite runs on: a page in `docs/` is its guide. Rows a
test starts from come from the factory, through the resource's own action; a test whose subject is
the action itself (its policy, its validation) calls the domain's code interface.

A project that writes a plugin boots the CMS in its own `test/test_helper.exs` as this suite does, with this package's
plugins and the prefix of its own test hooks, so a run killed part-way leaves none registered:

```elixir
:ok =
  MishkaCmsCore.Test.Boot.start!(
    otp_app: :my_extension,
    repo: MyExtension.Repo,
    endpoint: MyExtension.TestEndpoint,
    plugins: MishkaCmsCore.Application.plugins() ++ {{MODULE}}.Application.plugins(),
    sweep: ["Elixir.MyExtension.Test.Hooks."]
  )

ExUnit.start()
Ecto.Adapters.SQL.Sandbox.mode(MyExtension.Repo, :manual)
```

What it reads is `usage-rules.md`, with a snippet for each kind that a test of ours runs first.

## Rules

1. A feature lands with its test kit functions, contract case and stand-ins, not only its tests;
   the kit follows `Igniter.Test`'s shape (in-memory world, pipeable assertions on effects).
2. Wait on messages and telemetry (`assert_receive`), never `Process.sleep`, retries or a longer
   timeout.
3. `async: true` by default. A test is `async: false` only when it changes something every test sees
   (what it changes), and the reason is written at the top of the module.
4. No network: outside calls go through `Req.Test` stubs or a stand-in; live tests are tagged and
   excluded without their key.
5. Every mix task and installer is tested with `Igniter.Test`, including that a second run changes
   nothing.
6. The suite's setup (registry, repo, Oban, sweep) runs once in `test_helper.exs`, not per test.

7. A rule that must not touch the database proves it with `queries/1`, which answers the queries the
   test's own process made. How many rows came back is another question: a page that reads every row of a month into memory
   passes a query count, so a read that adds up has a bound on its rows too.
8. A row made with an actor is made as that person makes it, their permissions checked.
9. A new resource with a site joins the test that runs every action against another site, by name, from its first commit.
10. Waiting for a page: a press or a filter answers before the table's own load does, so one helper of `ConnCase` waits until
    the page has no message and no async left, and answers the HTML. Never count renders. It waits for every page the test
    opened, as they share one database connection, and a read stopped inside a query ends that connection
    (`DBConnection.OwnershipError`).

## Which libraries are under test

CI tests against the **released** Mishka packages, a clone with siblings against the **unreleased** ones in the folders beside
it, so a green clone does not prove CI. What only a newer library has is asked for in one function, in the code and in the
test. A page offers nothing the library does not have.

## Speed

A site with a person in it costs some 18 ms and 28 queries, and the first use of an event in a run compiles it once, some 40 ms
(mishka_commerce). A test asks for the sites it needs and no more.

A slow test is a bug. Every task checks and fixes it:

- Run `mix test --slowest 10` on what the change touched; put the slowest list in the task report.
- A test over about 1 second, or a suite that got slower, is investigated before the commit: why
  (`async: false` without need, a sleep, a real HTTP call, a plugin started per test, a database
  set up per test, a large fixture, a compile in the test) and refactored to be fast.
- What made it slow, if it can come back, becomes a `FRICTION.md` row and then a check.
