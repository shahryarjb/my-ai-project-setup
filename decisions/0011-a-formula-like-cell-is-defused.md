# ADR 0011: A cell that looks like a formula gets an apostrophe that comes off again

- Status: accepted
- Date: 2026-12-24
- Decision makers: the owner
- Links: [mishka_commerce ADR 0112](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0112-a-cell-that-looks-like-a-formula-gets-a-mark-that-comes-off.md)

## Context

A spreadsheet runs a cell that starts with `=`, `+`, `-` or `@`, and a visitor can write one.

## Decision drivers

- No formula runs from an export
- What goes out comes back the same

## Considered options

- **Put an apostrophe before it and keep it** — pros: the usual cure; cons: it stays in the text when the file comes back; why it lost: round trips change data.

## Decision

We will add one apostrophe to a text that starts with such a sign, or with apostrophes and then one, and the reader takes exactly one off that shape. A number is written as it is.

## Consequences

- **Positive**: safe exports that import unchanged
- **Negative**: importer and exporter must keep the pair
- **Obligations**: use the same pair in every export

## Confirmation

A round-trip test with `=x` and `'=x`.
