# ADR 0010: A secret is sealed for its place

- Status: accepted
- Date: 2026-12-24
- Decision makers: the owner
- Links: [mishka_commerce ADR 0083](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0083-a-secret-is-sealed-for-its-place.md)

## Context

All secrets were sealed for one purpose, so a sealed text opened wherever it was put: one site's sealed key worked in another's field.

## Decision drivers

- A secret of one site never works for another

## Considered options

- **One purpose for every secret** — pros: simple; cons: a copied sealed text opens anywhere; why it lost: site isolation.

## Decision

We will name the store, the resource and the field in the purpose a secret is sealed for; a sealed text that is sent in is treated as typed text unless it is the one the row holds.

## Consequences

- **Positive**: a copied secret is useless
- **Negative**: older secrets are re-sealed on the next save
- **Obligations**: read what was sealed before

## Confirmation

A test that moves a sealed text to another site and finds it does not open.
