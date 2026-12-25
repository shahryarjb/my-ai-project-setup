# ADR 0005: A plugin's block is a kind, and draws nothing when its plugin is off

- Status: accepted
- Date: 2026-12-23
- Decision makers: the owner
- Links: [mishka_commerce ADR 0044](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0044-a-block-of-a-plugin-is-a-kind-and-falls-silent.md)

## Context

A block goes where the site puts it in the page builder. A plugin can be switched off while its block is on pages.

## Decision drivers

- A switched-off plugin must not break a page
- What a person wrote in a block is kept

## Considered options

- **Take the component away when the plugin is off** — pros: nothing left behind; cons: an error on every page that has it, and the settings are lost; why it lost: it breaks pages.

## Decision

We will register a block as a plugin kind with a contract, written with a switch around it: it asks whether its plugin is on and draws nothing otherwise.

## Consequences

- **Positive**: pages survive a switch
- **Negative**: each block pays for the check
- **Obligations**: write the switch into every block

## Confirmation

A test with the plugin off: the page renders without the block.
