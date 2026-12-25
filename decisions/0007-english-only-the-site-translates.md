# ADR 0007: An extension brings English alone; the site translates

- Status: accepted
- Date: 2026-12-23
- Decision makers: the owner
- Links: [mishka_commerce ADR 0060](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0060-an-extension-brings-its-words-in-english-alone.md)

## Context

An extension once shipped its visitor words and texts in several languages and wrote them into each site. The owner decided against it on 2026-12-23.

## Decision drivers

- One place to translate, the same for every extension
- A word has one owner

## Considered options

- **Ship translations with the extension** — pros: a new site is translated at once; cons: never the languages a site needs; two owners of one word; why it lost: nobody can say which a release may change.

## Decision

We will ship English only. What a visitor reads is a key of the site (`MishkaCmsCore.Runtime.Translations`) made in every language of the site and named on `runtime:translations:used_keys`; what our code says is `gettext` with the backend of the core, gathered by the host.

## Consequences

- **Positive**: all extensions are translated in one place
- **Negative**: a new site in another language is in English until somebody translates it
- **Obligations**: never write a text in another language into `lib` or `priv`

## Confirmation

A test refuses a text in another language.
