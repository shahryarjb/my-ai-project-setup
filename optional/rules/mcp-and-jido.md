# MCP hub and Jido rules

For a project that serves an MCP hub or builds on Jido. Add them to the hard rules of `AGENTS.md`.

- **Newest versions**: every dependency at its newest release. The AI line is **Jido 3** (owner,
   2026-11-30, ADR 0002): `jido` from `agentjido/jido` main at a pinned commit, `ash_jido` from its
   `release/v3` branch, `ash_ai` and `req_llm` from Hex. A pinned commit moves forward only in its
   own commit, after the newer one compiles and the suite passes.
- **Jido and Ash AI: read the source and the examples, not memory**: Jido 3 is in beta and changes
    week by week. Before writing anything with Jido, ash_jido or Ash AI, read their source and
    examples in `tmp/refs/` (gitignored; `docs/agents/jido.md` says how to fetch it and what to read)
    and the skills `.claude/skills/jido` and `.claude/skills/elixir`.
- **The Jido ecosystem first**: before writing a piece that an agent framework would have (chat
    channels, MCP clients, connectors, memory, browser actions, evaluation, telemetry, dashboards,
    durable runs), look for it in <https://jido.run/ecosystem> and the newest repos of
    <https://github.com/agentjido>. Use the package when it runs on Jido 3 and fits the rules here
    (Ash rows, site isolation, Igniter install). When it does not, write down why in
    `docs/agents/jido.md` ("Ecosystem packages") with the date, and look again when it moves. Never
    copy its code by hand; never write our own copy of what a fitting package already does.

## MCP hub

- **Every MCP hub key is made in the admin** (owner, 2026-12-13): staff and site users, a site's own users included, get their keys from an admin on the dashboard (New access key with It acts
    as, the person's Agent access tab, the client pages). No site page, kit block or header link
    lets a signed-in visitor make or manage their own; agents still sign in through OAuth and the
    consent page.
- **Every new Ash action is a hub tool or skipped with a reason**. A resource on
    `"agent:actions"` (`Hooks.AgentActions`) lists the action, or skips it with a reason a reader
    understands; a site read that bypasses its tenant also gets its fence in
    `security_review_test.exs` and `docs/hub-security-review.md`. `coverage_test.exs` fails on an
    undeclared action, `security_review_test.exs` on an unreviewed bypass.
