# ADR 0002: Personal data stays out of the event log

- Status: accepted
- Date: 2026-12-21
- Decision makers: the owner
- Links: [mishka_commerce ADR 0012](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0012-buyer-data-stays-out-of-the-event-log.md)

## Context

An event log such as AshEvents keeps the values of every change. An erase must remove a person's name, email and addresses for good.

## Decision drivers

- An erase must be complete
- The log must still say what happened

## Considered options

- **Log everything and clean the log at an erase** — pros: the log is complete until then; cons: an erase has to chase every copy; why it lost: one missed value breaks the promise.

## Decision

We will not track the resources that hold personal data in the event log. A person's story in Activity comes from event rows of its own, through an `activity:sources` source: who did what and when, and which fields changed by name, never a value.

## Consequences

- **Positive**: an erase has nothing to chase
- **Negative**: the log cannot replay personal data
- **Obligations**: mark personal fields of a logged resource so the log leaves them out, or move them to a resource outside the log

## Confirmation

A test: after an erase no table holds the person's values.
