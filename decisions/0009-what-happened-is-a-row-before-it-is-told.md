# ADR 0009: What happened is a row before it is told outside

- Status: accepted
- Date: 2026-12-24
- Decision makers: the owner
- Links: [mishka_commerce ADR 0080](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0080-what-happened-is-a-row-before-it-is-told.md)

## Context

A notice told by a process after the commit is lost when the server stops or a plugin hangs.

## Decision drivers

- Lose nothing somebody waits for
- Cost little when nobody listens

## Considered options

- **Tell from a process after commit** — pros: no table; cons: lost on a stop; why it lost: a lost notice is work nobody does.

## Decision

We will write a happening row in the transaction of what happened, only when somebody waits, and let a job hand it to every listener: webhooks, rules and Automation.

## Consequences

- **Positive**: delivery survives a restart
- **Negative**: a listener may be handed it twice
- **Obligations**: a listener keeps the happening's id unique

## Confirmation

A test that stops the job and runs it again.
