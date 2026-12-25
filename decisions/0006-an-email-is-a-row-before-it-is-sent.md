# ADR 0006: An email is a row before it is sent

- Status: accepted
- Date: 2026-12-23
- Decision makers: the owner
- Links: [mishka_commerce ADR 0051](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0051-an-email-is-a-row-before-it-is-sent.md)

## Context

A message must be sent once although a job runs again, two nodes run it, a webhook comes twice or a plugin asks often. The CMS mailer sends what it is given, as often as it is given it.

## Decision drivers

- Send once
- Decide at the last moment whether it may still go
- Keep no second copy of personal data

## Considered options

- **Send from the action that caused it** — pros: little code; cons: a repeat or a crash sends twice or not at all; why it lost: no row holds the message to once.

## Decision

We will write a row for each message, one for each email, thing it is about and way it goes, held unique by the database, with what happened. Its job writes the text late, asks whether it may still go, turns the row from waiting to handed and hands the email to the mailer in the same transaction. The subject is kept, the text is not.

## Consequences

- **Positive**: no double send, and what was held back shows its reason
- **Negative**: one more table and job
- **Obligations**: a plugin's channel gets the row's id as its idempotency key

## Confirmation

A test that runs the job twice and finds one email.
