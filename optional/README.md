# Optional parts

Copy one only when its line is true of the project. `bin/setup` copies none of them.

| Path | When | What to do |
|---|---|---|
| `.claude/skills/jido/`, `docs/agents/jido.md` | the project builds agents on Jido | copy both, add `rules/mcp-and-jido.md` to `AGENTS.md`, add the Apache licence note of the skill to `REUSE.toml` |
| `rules/mcp-and-jido.md` | the project serves an MCP hub, or builds on Jido | add its rules at the end of the hard rules, with the next numbers |
| `rules/money-and-payments.md`, `docs/agents/money.md` | the project keeps amounts of money or takes payments | copy the guide, add the rule to `AGENTS.md` |
| `rules/browser-tests.md`, `docs/agents/browser-tests.md` | the project has LiveView pages: consider it for every one; the owner's Chrome check stays | copy the guide, add the rule to `AGENTS.md`, add `phoenix_test_playwright` to test deps and the Playwright install step to CI |
| `rules/design-folder.md` | the project has a clickable design in `develop/` | add the section to `docs/agents/working.md` |
| `rules/commits-to-master.md` | the owner says, in writing, that this repo takes commits on `master` with no PR | replace the branch and PR rule of `AGENTS.md` and `docs/contracts.md` |
| `docs/agents/mob.md` | the project has a native app made with [Mob](https://github.com/GenericJam/mob) | copy it, add its line to the tables of `AGENTS.md` and `docs/INDEX.md` |
| `docs/agents/test-kit.md`, `test/credo/render_async.ex` | the project ships a test kit and has admin pages | copy both, add the check to `.credo.exs` |
| `.github/workflows/masters.yml`, `.github/actions/beside-masters/` | the project must be tried against the `master` of its sibling packages before a release | copy both and name the siblings |
| `commercial-license/` | the extension is sold, not open source | follow its README; without it a project is Apache-2.0 |
| `.claude/skills/{ask-matt,chief-of-staff,loop-me,teach,to-questionnaire,wizard,writing-beats,writing-fragments,writing-shape}/` | the project has work that is not code: teaching, drafting articles, questionnaires, a wizard for a person's steps. `ask-matt` is the guide to the whole set, so it comes only with all of them | copy the folder, and add its line to Matt Pocock's block of `REUSE.toml` (MIT) |
