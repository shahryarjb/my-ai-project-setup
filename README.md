# AI setup for Mishka projects

The rules, guides, skills, hooks and checks an AI agent needs in a Mishka CMS extension, or in a library of ours. This repo is the source of truth:
a rule changes here first, then in the projects.

## How to use it

Get it once:

```bash
git clone https://github.com/shahryarjb/my-ai-project-setup.git
```

**A new project** (app, module, readable name):

```bash
bin/setup ../mishka_x mishka_x MishkaX "Mishka X"
```

For a package that works without the CMS, add `--library` first: it leaves out the pages about the CMS and takes the versions of
`library/`. `bin/check` takes it too.

It copies `project/`, fills in the names and never overwrites a file. Then, in the project:

1. `grep -rn 'FIT:' .` shows the lines only you can write. Fill them.
2. Move `mix.exs.parts` into `mix.exs` and delete it.
3. Look in [`optional/`](optional/README.md) and [`decisions/`](decisions/README.md) for what else fits.
4. `git config core.hooksPath .githooks`, `MIX_ENV=dev mix usage_rules.sync --yes`, then `mix ci`.

**A project that exists:**

```bash
bin/check ../mishka_x
```

It lists what is missing or differs, and changes nothing (with no `mix.exs` there, give the three names as well). `bin/setup` adds the missing files and keeps yours. Compare the ones
that differ: a better general line comes here first.

**Or let your agent do it.** Say:

> Read README.md and AGENTS.md in my-ai-project-setup, then bring this project's AI files up to date from it. Keep what is
> this project's own, fill the FIT lines, and show me the list before you commit.

## What is inside

| Folder | What | Use |
|---|---|---|
| `project/` | everything a project gets, at the same paths: `AGENTS.md`, 32 skills, principles, guides, hooks, CI, Credo checks | copied by `bin/setup` |
| `library/` | what a library has in another version, and in `skip.txt` what it does not get | used by `bin/setup --library` |
| `optional/` | the commercial licence, nine skills for work that is not code, Jido, money and payments, a native app with Mob, a design folder, commits on `master` | copied by hand when it fits |
| `decisions/` | 11 decisions that hold for any extension | read, or copied as an ADR |
| `bin/files.tsv` | each file: copy as it is, fit to the project, or optional | read by `bin/check` |
| `bin/nothing-lost` | names every sentence a change would lose | run before a commit here |
| `SOURCES.md` | where each file came from, what was left out, and links to see a rule in a real project | only read |

`{{APP}}`, `{{MODULE}}`, `{{NAME}}` and `{{AREA}}` (the app without `mishka_`) are the names `bin/setup` fills in.

## Where a rule stands

| Place in a project | Holds |
|---|---|
| `AGENTS.md` | what every task needs, one or two sentences a rule |
| `docs/STRUCTURE.md` | all our repos and what each is for, and where a file goes |
| `docs/principles/` | how we write Elixir in any project |
| `docs/agents/` | how it is done in a CMS extension |
| `.claude/skills/` | the steps of a job |

## Good to know

- `FRICTION.md` and `TODO.md` come with an empty table. Each project's agents fill their own; rows are never copied between projects.
- A shared rule, skill or check that changes in any project comes here as a PR, so all projects stay the same: `project/docs/contracts.md`,
  "A shared file changed".
- To change a rule: edit `project/`, `library/` or `optional/`, note it in `SOURCES.md` when it came from another repo, then bring it to each
  project. `bin/nothing-lost` says what the change lost; a sentence only reworded gets its line in `bin/reworded.tsv`.
- Licence: a project is Apache-2.0. One that is sold takes Mishka's [commercial licence](optional/commercial-license/README.md).
- This repo is public: nothing from a private project goes in.
