# ADR 0004: Admin tables and forms are mishka_gervaz's; a public form is a kit component

- Status: accepted
- Date: 2026-12-21
- Decision makers: the owner
- Links: [mishka_commerce ADR 0018](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0018-public-shop-forms-are-kit-components.md)

## Context

A public page is kit components kept as rows of HEEx and compiled at run time; its CSS is found by walking `component_name` in templates, so a LiveComponent such as a gervaz form would be drawn unstyled there.

## Decision drivers

- One way to declare admin tables and forms
- A public page must be styled and editable in the builder

## Considered options

- **A public LiveView that mounts gervaz forms** — pros: reuses the form DSL; cons: a public page is never a LiveView of an extension; why it lost: the CMS rule.
- **A gervaz renderer on kit components and a core change** — pros: one DSL everywhere; cons: not a small change; why it lost: no page waits on it.

## Decision

We will declare every admin table and form in a resource's gervaz DSL, and write a public form as a kit component whose inputs are the site kit's, each calling one Ash action as the visitor with a guarded_struct input.

## Consequences

- **Positive**: admin pages stay uniform
- **Negative**: two checks instead of one
- **Obligations**: replace this decision when gervaz gains a public renderer

## Confirmation

Tests fail on hand-written admin markup and on a kit input that is not a kit component.
