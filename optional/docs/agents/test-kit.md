# The test kit

What `lib/{{APP}}/test/` and `test/support/` give a test of {{NAME}}. The kit in
`lib/` is shipped: a plugin's own suite uses it too (`usage-rules/testing.md`). Why it has this shape, and the rules:
[testing.md](testing.md). Current.

## Write a test as one pipe

```elixir
defmodule {{MODULE}}.Records.PublishTest do
  use {{MODULE}}.Test.Case, async: true

  alias {{MODULE}}.Events

  test "a plugin of the site stops a publish, and nothing is written" do
    world()
    |> site(:one)
    |> answer(Events.record_before_publish(), fn _payload -> {:refuse, "We rest today."} end)
    |> assert_unchanged(&act(&1, "publishes the record", fn world -> publish(world) end))
    |> assert_refused("rest today")
    |> refute_told(Events.record_published())
  end
end
```

(`publish/1` is that area's own verb.)

| Part | Calls |
|---|---|
| Sites | `site(world, :one)`; a name used again goes back to that site |
| People | `person(world, :owner)`, `:master`, `:nobody`, `:visitor`, or `person(world, :clerk, [names])` |
| Things | `thing(world, :post, &create!(&1, Resource, %{...}))`, read with `thing(world, :post)`, read again with `refresh/2` |
| A step | `act(world, "says it in words", fun, keep: :record)`. `as(world)` is the tenant and the actor of a call |
| Plugins | `plug_in(world, MyPlugin)`, `answer(world, question, fun)`, `hear(world, notice)`, `switch/3`, `setting/3`: each for the current site alone |
| The answer | `assert_ok/1`, `assert_refused/2`, `assert_forbidden/1` |
| The news of the last step | `assert_told/3`, `refute_told/2`, `assert_announced/3` |
| The rows | `assert_unchanged/2`, `assert_changes(world, %{Resource => %{made: 1}}, step)` over every resource of the domain |
| Jobs and cost | `assert_job/3`, `assert_queries/3` |

A failed assertion prints `story(world)`: each step in words, what it answered, what was told.

A notice is told in a process of its own. The assertions wait for those processes to end, so no test
waits by the clock and `refute_told/2` is not a guess.

**An area adds its verbs** as a module of plain functions that take a world and answer one, in
`lib/{{APP}}/test/<area>.ex` (`{{MODULE}}.Test.<Area>`), and its tests import it. An
assertion of its own (a count, a total, a mail) is a function of the same shape there.
No shared file changes.

## Prove a plugin in three lines

```elixir
defmodule MySite.MyPluginTest do
  use {{MODULE}}.Test.PluginCase, plugin: MySite.MyPlugin, async: true
end
```

A lane that makes a plugin kind writes its case too: a list of checks, as the moduledoc of
`{{MODULE}}.Test.PluginCase` shows (`{{MODULE}}.Test.PluginCaseTest.RateCase` is one).

## A page in a test

A press or a filter answers before the table's own load does. `{{MODULE}}.ConnCase.at_rest/1` waits until the page has no
message and no async left, however many it takes from a form to the page and on to a table, and answers the HTML. Never count
renders, and write no `settled/1` of your own.

It waits for every page the test opened, as they share one database connection: LiveView stops the read of a table that leaves
a page, and one stopped inside a query ends that connection (`DBConnection.OwnershipError`). So a page that hears news finds
what it still draws first, and asks only those tables to read again.

## What a visitor may not learn

A new resource with a `public_` or `my_` read is walked by `test/{{APP}}/visitor_leaks_test.exs`
at once (AGENTS.md, rule 25). When it names yours, close the field or the relationship; name an exception
only where the visitor reads the same rows anyway.

**A new resource** adds a `row/2` clause to `test/{{APP}}/tenant_test.exs`, which fails by the
resource's name until it has one. The schema test and the authorizer task find it by themselves.

How the kit is laid out, how a test hook is named and where rows come from: [testing.md](testing.md).

## Two at once

A rule that rests on a lock or a unique index is proved on real connections, outside the sandbox: one verb commits what it
needs and deletes it afterwards, another does one thing several times at the same moment. Take the lock out once and see the
test fail. The pool of the test database has more connections than the things that run at once
(`mishka_commerce/lib/mishka_commerce/test/at_once.ex`).

## Sums in a test

Where numbers are kept beside the rows they count, one assertion works every number out again from the rows. End a test of a
new way to change them with it.

## What is not async

| What | Why | So |
|---|---|---|
| A page (`{{MODULE}}.ConnCase`) | `localhost` and the "installed" mark are the node's | `async: false`, and few of them: test the rule below the page |
| The write of a setting or of a plugin's switch | the settings cache reads the row back in a process of its own, which has no connection of an async test | the test of the write itself is `async: false`; every other uses `setting/3` and `switch/3`, which fill the cache alone |
| A plain hook on an event | it changes the event for every site | use `plug_in/2` or `answer/3` with a site |

## Fill the sample sites

An area adds its sample rows with one module that is run for each development site, as the owner of that site and through the
actions a person uses. It makes only what is missing, so the seed runs twice, and a test seeds the sample sites and presses
what their pages offer: sites a test builds for itself are better than the samples, and hide what is wrong with them
(`mishka_commerce/lib/mishka_commerce/dev/samples.ex`).
