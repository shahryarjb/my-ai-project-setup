# Money and payments

For a project that keeps amounts or takes payments. Add to the hard rules of `AGENTS.md`.

- **Payments and money**: payments go only through `mishka_pay`, with keys per store in a test
    and a live set. Tax is the provider's tax service. An amount is ex_money's `Money`,
    of the type `{{MODULE}}.Amount`, never a float: `docs/agents/money.md`.
- **The truth test**: a payment stage is called done only after its flow ran once against the provider's sandbox.

The guide: [../docs/agents/money.md](../docs/agents/money.md).
