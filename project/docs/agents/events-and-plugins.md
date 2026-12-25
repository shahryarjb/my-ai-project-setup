# Events and plugins: for an agent who fires one or adds a kind

How {{NAME}} asks and tells plugins, and how a new event, place or kind is added. Every extension point is a
`mishka_installer` event. What a plugin's author reads is `usage-rules.md`: the payload of every event is in
`usage-rules/events.md` and nowhere else. How a plugin itself is written: [writing-a-plugin.md](writing-a-plugin.md).

<!-- FIT: the modules that name and fire the events, by the parts of this table -->

| Part | What it does | In mishka_commerce |
|---|---|---|
| the names | every name, once, as a function, and which keys of a question a plugin may change | `MishkaCommerce.Events` |
| the runner | asks and tells, the only way an event of ours runs. Its moduledoc is the contract | `MishkaCommerce.PluginRun` |
| the plugins | which plugins run, and which a site has on | `MishkaCommerce.Plugins` |
| the kinds | how a kind is built, and one module for each | `MishkaCommerce.Plugin` |
| the places | draws the parts of a place, for who may see them | `MishkaCommerceWeb.Slots` |

- A question before a write: `MishkaCmsCore.Runtime.Resources.Changes.PluginBeforeHook`.
- A web request: `Hook.call("web:request:{{AREA}}_...", conn)`; a plugin may halt it.
- An event is named `{{AREA}}:<thing>:<what>`.

## What is a plugin, and how an event is named

Hard rules 5 and 26 in full.

- **Plugin-based everywhere**: <!-- FIT: the things of this project a plugin brings --> a list
  action, an export or import format, a report or a card on a page is a plugin on a Mishka Installer event, and every
  place another package may want to extend fires an event. {{NAME}} stays small: <!-- FIT: what never goes into it -->
- **Event names follow one rule** and are written once: `{{AREA}}:<page>:<place>` is a place on a page a plugin
  fills, `{{AREA}}:<record>:before_<verb>` runs before {{NAME}} does something and its answer is read, and a
  past tense (`{{AREA}}:record:published`) tells what happened, nothing is read back. A `before_` point that
  cannot run, raises or runs out of time refuses the action: a failing plugin is never the same as no plugin. A plugin
  that is off leaves no part on any page. Every event a plugin can hear is named in `usage-rules/events.md` in the
  commit that fires it.

## Ask and tell

- **Ask before the transaction opens**, in `before_transaction`: the plugins run on a connection of their own and see
  nothing uncommitted. **Tell after commit.**
- Give the payload the record and never a secret, a visitor's text or an address. It carries `site_id`.
- What comes back is another package's input: check it as you check a form's.
- **An action asks and tells with two shared changes**, one that asks and one that tells. Write no change of
  your own for it: name the event and the payload, a key for the record or a function of yours that answers the map
  (`mishka_commerce/lib/mishka_commerce/resources/__changes/`):

  ```elixir
  change {Ask, question: Events.record_before_pause(), payload: :record, on: :state}
  change {Tell, notice: Events.record_paused(), payload: :record}
  ```

  The first can ask once for many records, and the second can tell several things, or nothing. It tells after the outermost
  commit, so an action inside another's transaction is told only when the whole stays.
- The runner is called straight only by code that reads what a plugin changed. A test names each such place.
- **A question fails closed**: a plugin that raises, is late or answers something else refuses. The runner calls the plugins one
  by one, since a chain that stops at the first failure never asks a later one that would refuse.
- **A notice may be lost** when the server stops. What somebody waits for is a row first:
  [outside-calls.md](outside-calls.md).

## A new event is done when

1. its name is written once, one line in its block of the names, with the keys a plugin may change;
2. it is fired through the runner, and a test asserts it, with a plugin that hears it or refuses it;
3. its row in `usage-rules/events.md` says "now", with its payload; `agent_files_test.exs` fails until it is there.

A name that nothing fires yet says "not yet" in that table, so nobody builds on it.

## A new kind is done when

1. it is a contract as the example of its moduledoc, on a list of event names;
2. one module of the area asks it, turns a failure into a refusal, and reads which plugins the site has on;
3. its case is `lib/{{APP}}/test/<kind>_case.ex`, built on the plugin case every kind shares;
4. `usage-rules/` has a small working example of it, whose test is that case.

## A new place

One line where the places are named, and one call where it is drawn. A place with no part draws nothing. Its row in the usage
rules says "now".

## Traps already met

- `Hook.call/3` of the installer answers the input unchanged when a plugin raises: never call it for an event of ours, only the
  runner does.
- A plugin's exception holds its payload. Log what kind of failure and where, never its text.
- A test that plugs in a plugin the package ships must leave it on for the other sites when it ends.
