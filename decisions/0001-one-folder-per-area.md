# ADR 0001: Each area has its own folder, and shared files only fold what areas give

- Status: accepted
- Date: 2026-12-21
- Decision makers: the owner
- Links: [mishka_commerce ADR 0003](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0003-one-folder-per-area-and-folded-registration.md)

## Context

Several builders work at once on one extension, which normally keeps one domain file, one plugin list, one routes file and one menu.

## Decision drivers

- Parallel work must not edit the same file
- What an area adds is found in one place

## Considered options

- **One domain file, plugin list, routes file and menu for the whole extension** — pros: the usual Ash and Phoenix layout; cons: every lane edits the same files; why it lost: it makes merges conflict.

## Decision

We will give each area its own folder with a Spark fragment of the domain and an `Area` module (`plugins/0`, `routes/1`, `menu/0`, `settings/0`, `topics/0`, `samples/0`), and the shared files only fold the list of areas. A block one area adds to another area's record page is a page part in its own folder.

## Consequences

- **Positive**: no lane edits a file another lane owns
- **Negative**: resource modules are one level deeper, `<Module>.<Area>.<Resource>`
- **Obligations**: keep the double-underscore folders inside their area

## Confirmation

A review step: a change of one area touches no other area's folder.
