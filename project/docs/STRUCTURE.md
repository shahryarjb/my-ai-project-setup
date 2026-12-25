# The map: our repos, and where a file goes

Two questions: **which repo** holds the thing, and **which folder** of this one. Read it before you add a file, a folder or a
dependency, and before you write something another repo may have already.

## The repos

All on `https://github.com/mishka-group/<name>`. To read one: a sibling checkout (`../<name>`) first, then `deps/<name>`, then GitHub.

| Repo | What it is for | Go there when |
|---|---|---|
| **The CMS** | | |
| `mishka_cms` | the Phoenix app that people run: config, installed extensions, demo image, the shared CI workflows | wiring an extension in, CI |
| `mishka_cms_core` | the engine: sites (tenants), accounts, permissions, settings, runtime pages and components, translations, mail, notifications, jobs | anything every extension needs; the reference for patterns |
| `mishka_cms_builder` | the visual editor of pages, layouts and components | the canvas, its panels, drag and drop |
| **Extensions of the CMS** | | |
| `mishka_blog` | posts, bloggers, comments, ratings, feeds | the reference for an extension |
| `mishka_document` | versioned docs in many languages, with reviews | the reference for an extension |
| `mishka_automation` | workflows, AI models and agents, MCP, channels, knowledge | anything with AI: other extensions ask it |
| `mishka_commerce` | the shop: products, stock, carts, orders | selling; at its first stage |
| `mishka_cms_migration` | brings a WordPress site into the CMS | imports from another system |
| `mishka_cms_auth_google`, `_github`, `_slack`, `_discord` | one sign-in provider each, as a plugin | the smallest real examples of a plugin |
| **Libraries, usable without the CMS** | | |
| `mishka_installer` | plugins, events and hooks | an extension point |
| `mishka_gervaz` | admin tables and forms as a DSL on Ash resources | a table, a form, a field type, an error a person sees |
| `guarded_struct` | structs with validation, sanitizing and nesting | the shape of an input, an option or an answer |
| `mishka_pay` | payments: Stripe, PayPal, more as plugins | any payment; the model for a package's `mix ci`, `AGENTS.md` and test kit |
| `mishka_slug` | slugs that keep the script of the language | an address made from a title |
| `mishka_chelekom` | UI components for Phoenix and LiveView | a component; also how we write Igniter tasks |

Private repos are not listed here, since this page may stand in a public one.

### Who depends on whom

```
guarded_struct
  ├─ mishka_installer ── mishka_pay
  ├─ mishka_slug
  └─ mishka_chelekom
mishka_gervaz

mishka_cms_core          uses installer, guarded_struct, gervaz, slug
  ├─ mishka_cms_builder
  ├─ mishka_cms_auth_*
  └─ the extensions      blog, document, automation, migration; commerce also uses pay
        └─ mishka_cms    the host; ships with blog, document and the sign-ins
```

A dependency points up in this tree, never down: the core knows no extension, and a library knows no CMS. What two extensions
share goes into the core or a library. One extension reaches another only through events, as an optional dependency.

## This project

<!-- FIT: take out what this project does not have, and add its own areas under lib/ -->

```
{{APP}}/
├── AGENTS.md                    the rules, read first; CLAUDE.md, GEMINI.md, .cursorrules only point to it
├── README.md                    what a person gets, how to install
├── GLOSSARY.md                  one word for one idea
├── FRICTION.md  TODO.md         what an agent had to guess; the known gaps
├── CHANGELOG.md  SECURITY.md
├── usage-rules.md, usage-rules/ for who builds on this package; ships with it
├── dependency-rules.md          links to the rules of the dependencies, made by a tool
├── mix.exs                      siblings through mishka_dep/2; the `ci` alias
│
├── lib/
│   ├── {{APP}}.ex               the Ash domain and its code interfaces
│   ├── {{APP}}/                 what it does, no web
│   │   ├── application.ex       supervises the plugins it lists in plugins/0
│   │   ├── provision.ex         what installing on a site creates: permissions, settings
│   │   ├── events.ex            the events it fires
│   │   ├── <behaviour>.ex       a contract other extensions implement, such as source.ex
│   │   ├── <area>/              one folder for each area of the product
│   │   ├── resources/           Ash resources, their shapes inside
│   │   │   └── __changes/  __validations/  __calculations/  __preparations/ …
│   │   ├── plugins/             hooks of mishka_installer
│   │   ├── workers.ex           what the app attaches for its jobs, such as telemetry
│   │   ├── workers/__helpers/   code only the jobs use
│   │   └── _helpers.ex          or __helpers/<topic>.ex
│   └── {{APP}}_web/             what is seen; may call the part above, never the other way
│       ├── routes.ex            @behaviour MishkaCmsCore.ExtensionRouter: routes(:admin | :public | :api)
│       ├── sidebar_menu.ex      the "sidebar:menus" plugin: the menu entry, each page's permission written once
│       ├── live/admin/dashboard/<page>/   index.ex and index.html.heex, one thin LiveView a page
│       ├── controllers/         downloads, feeds, webhooks
│       ├── templates/           function components the pages share
│       └── ash_json_api_router.ex   only when it serves JSON:API
├── priv/
│   └── cms_ui_kits/{{APP}}.json the components of the visitor's pages; the pages themselves are made in the CMS
├── config/                      only to run and test this repo alone
├── test/
│   ├── {{APP}}/  {{APP}}_web/   the same paths as lib/
│   ├── support/  fixtures/      cases, factory, fakes; answers recorded from the real service
│   └── credo/                   our own Credo checks
│
├── docs/
│   ├── INDEX.md                 every page, start here
│   ├── STRUCTURE.md             this page
│   ├── principles/              how we write Elixir in any project
│   ├── agents/                  how it is done in a CMS extension, one topic a page
│   ├── adr/                     decisions, with their reasons
│   ├── artifacts/  handoffs/    illustrated guides; work passed on
│   └── REVIEW.md  contracts.md  guardrails.md
├── .claude/
│   ├── skills/                  the steps of a job
│   ├── hooks/                   stops commands that lose work
│   └── settings.json            what an agent may do
├── .github/                     CI, thin callers of the shared workflows
├── .githooks/                   the check before a commit
└── LICENSES/  REUSE.toml        the licence of each file
```

## Where does it go?

| You have | It goes to |
|---|---|
| a rule about data | the resource, as a validation, a change or a policy |
| code one part uses | that part's `__` folder |
| code two parts use | the closest folder that holds both; the table of helpers has the details |
| an admin page | `live/admin/dashboard/<page>/`, its route and its menu entry |
| something a visitor sees | a component of the UI kit under `priv` (tree above), never a route or a module |
| a point where others may join in | an event, and its line in `usage-rules/events.md` |
| a rule for agents | the page of its topic; one line in `AGENTS.md` only when every task needs it |
| a reason somebody will ask for | a decision in `adr/` |

How a folder with `__` names its module, the rules for helpers, and the trees of the core, the builder and the host: the
`mishka-code-design` skill, `references/structure.md`.
