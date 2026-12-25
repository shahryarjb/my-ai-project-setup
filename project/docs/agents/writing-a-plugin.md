# Write a plugin

For who adds something to {{NAME}} from another package, and for {{NAME}} when it adds something to another extension. A plugin is
one or more modules in a package of its own. Each joins an extension at one name, and the other side is not changed: with the
package removed, nothing of it is left. How {{NAME}} fires its own events: [events-and-plugins.md](events-and-plugins.md).

<!-- FIT: the plugins of this project for other extensions, and the kinds it takes itself -->

## A plugin of this extension

1. Pick the event, the place or the kind it joins: `usage-rules.md` and `usage-rules/events.md` have every name.
2. Write the module. The contract checks it as it compiles.
3. Prove it with the test case of its kind.
4. Let the application of the package supervise the module, as every mishka_installer plugin. That is the whole registration.

A contract asks of every plugin the same things (`mishka_commerce/lib/mishka_commerce/plugin/`):

| Option | What it is |
|---|---|
| `key:` | Its own name: the package, a dot and a word (`my_package.points`). It never changes: a site's switch is kept by it |
| `label:` | The name a page shows |
| `summary:` | One sentence on what it does |
| `plugin:` | The key of the plugin it is a part of, when several modules have one switch |
| `on_by_default:` | Whether a site that never touched the switch has it on |
| `priority:` | Where it comes among the plugins of its name, low first |
| `settings:` | The guarded_struct a site fills in on the plugin's page |
| `always_on:` | No site may turn it off: another part stands on it |
| `maker:` | Who made it |
| `mark:` | What it is drawn with: `image`, a path the site serves, before `icon` with its `colour` and `ink` |

The label and the summary are written as plain English texts and translated when drawn.

**Several modules, one plugin.** One module has the plugin's own `key`, with its `label`, `mark`, `maker` and `settings`. Every
other module has a key of its own and names the first with `plugin:`. They are one entry with one switch: off takes all of them away,
in that site alone.

## What a plugin is held to

- **It never acts for another site.** Every call, job and query carries the `site_id` it was given.
- **It never writes in a question.** That is asked before the change and may be refused by the next plugin. One that is late, raises
  or answers something else **refuses**.
- **It never counts on a notice to arrive.** It runs once, after commit, and is lost when the server stops. Queue a job in it
  when missing one matters, and make the job safe to run twice ([jobs-that-run-twice.md](jobs-that-run-twice.md)).
- **It never writes a person down.** No email, name, address or payload in a log, an error, telemetry or a job's arguments:
  carry ids and read the record again.
- **It never keeps a secret in the open**: it goes into `settings:`, is sealed, and no page shows it again.
- **It never calls a function without a `@doc`, or a resource with `authorize?: false`**, and listens to no Ash signal or internal
  hook of another extension: they change with no word.
- One that raises or is slow never takes a page down with it. It is left out, or refuses where it was asked first, and is counted
  with the name of the error.

## What another package reads

`usage-rules.md` says in its first lines what the package keeps, the words it uses, and a table "You want to / Read". Every event,
place and kind is marked **now** or **not yet**; each kind has a whole small module to copy, that a test of ours runs.

## A plugin for another extension

The dependency is optional: {{NAME}} compiles and runs without it. One module holds every call to it, says
`@compile {:no_warn_undefined, TheirModule}` and asks `Code.ensure_loaded?/1` first:

```elixir
defmodule {{MODULE}}.Tagging do
  @compile {:no_warn_undefined, MishkaAutomation.API}

  def available?(site_id),
    do: Code.ensure_loaded?(MishkaAutomation.API) and MishkaAutomation.API.available?(site_id)
end
```

Where it is absent or off for a site, `available?/1` is false and nothing of it shows: no button, no tab, no dead link. A module
that `use`s one of its contracts is compiled only when the package is there.

### What an agent and a workflow can do with this extension

Every action of a domain becomes a tool of an agent and a step of a workflow, with the policies of the resource, by one module:

```elixir
defmodule {{MODULE}}.Hooks.AgentActions do
  use MishkaCmsCore.Agent.Actions,
    domains: [{{MODULE}}],
    prefix: "{{AREA}}",
    group: "content"
end
```

The action `:restore` of `{{MODULE}}.Record` is then the tool `{{AREA}}:record:restore`. `skip:` keeps an action out, with its reason: a
`system_` action, one that writes a secret. `rules: [{Resource, :action, :person}]` keeps one for a person. A read runs at once; a change asks a person first until
the site sets it to run without asking.

A step type, a template, a check or a block of mishka_automation is a module of its contract and a hook that adds it to its
event:

```elixir
defmodule Steps do
  use MishkaInstaller.Event.Hook, event: "automation:step_types", initial: %{priority: 50}

  @impl true
  def call(%{modules: modules} = data),
    do: {:reply, %{data | modules: modules ++ [MyPackage.Send]}}
end
```

Say the `effect` of a step truthfully: a person is asked, or the step held, by it. A text goes to a model only through a job the
extension names, comes back as a draft, and a person accepts it. The whole small example is
`mishka_automation/test/support/outside_shop/`, explained in `mishka_automation/docs/plugin-in-one-page.md`.
