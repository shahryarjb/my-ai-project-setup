---
name: verify
description: See a change to {{NAME}} working as a visitor, a site admin or a master would, in a running CMS. Use it after a change to a page, a component, an action, a permission or a plugin and before saying it works, or when someone asks to run, try, check or show it.
---

# See it work

A green suite says the code does what its tests ask. This says a person can use it. Test data only.

## 1. A CMS with {{NAME}} in it

{{NAME}} has no app of its own: it runs inside [Mishka CMS](https://github.com/mishka-group/mishka_cms). When a
CMS that loads this checkout is running already, and is yours to use, go to step 2. Otherwise:

1. Link this repo, and each Mishka repo you change, into `mishka_cms/__extensions/`.
2. Wire it in the host as `docs/agents/extension-wiring.md` says. Those lines are never committed.
3. In `mishka_cms`, with a database name and a port nobody else uses:

```bash
export DB_NAME=<a name of your own> PORT=<a free port>
mix deps.get && mix assets.setup
mix dev_reset                        # drops and remakes $DB_NAME, never on a database somebody uses
mix copy_js_assets
mix run priv/repo/dev_seeds.exs
mix phx.server
```

4. Open `/admin/dashboard/{{AREA}}` and press the set-up button for a site.

## 2. Sign in

| Who | Where |
|---|---|
| owner of a site | `http://localhost:<port>/auth` |
| somebody with no permission | the site's `/auth` |
| a master | `http://localhost:<port>/auth?master_user=true` |

Their accounts and password are those of the dev seed, `mishka_cms_core/lib/mishka_cms_core/dev/generator.ex`. Write the
password nowhere.

## 3. Use what you changed

<!-- FIT: the pages, components and outside services of this project, one line each with how to try it -->
- Do it wrong: an empty form, a bad value, the same link twice, a link changed by hand.
- Do it as a master on All sites and as a site admin, on a phone's width, on a second site.

## 4. One thing that must be refused

| Try | The answer |
|---|---|
| open `/admin/dashboard/{{AREA}}` as somebody with no permission | the page does not open |
<!-- FIT: the other refusals of this project -->

## 5. Read what really happened

For a change that writes something: "ok" says the action returned. A receipt says what the CMS found afterwards, stage by stage: the row
read back, the others told, the page that showed it.

- **The MCP hub of a CMS on your own machine is among your tools** (`find_tools`, `call_tool`): do your change once through it, on
  test data, never on a live site. The answer names a receipt when one was kept; read it with `receipts.read` and its id. Done is
  `verified`. `stopped_at` names the stage to look at first; `pending_stages` still wait and have not failed. To save tokens, search
  with two or three words, and ask `receipts.recent` for one operation with `limit` 1.
- **The answer is `asked`**: a person has to say yes in Decisions first. Tell them, and read `decision_status`. Never press yes yourself.
- **No receipt in the answer**: receipts are off, or the operation declares none (`agent:operations`). Read the record back through the hub.
- **There is no hub**: go on without it, and suggest it to the person once, with these steps:

  1. Add [Mishka Automation](https://github.com/mishka-group/mishka_automation) to the CMS, sections 1 and 2 of
     [its `verify` skill](https://github.com/mishka-group/mishka_automation/blob/master/.claude/skills/verify/SKILL.md), and set it up for the site.
  2. As a master: Settings, General, Agents, "Keep agent receipts".
  3. `claude mcp add --transport http mishka-all http://localhost:<port>/mcp/all`
  4. In `claude`: `/mcp`, `mishka-all`, sign in with a test account, and pick "Also change things".

## 6. Show it

What you did and saw (a picture with its address), what was refused and with what sentence, the errors of the browser
console and server log or that there were none, and what you did not try. A wrong page is a finding even if your change
did not cause it: name it, fix it only when it is part of the task.
