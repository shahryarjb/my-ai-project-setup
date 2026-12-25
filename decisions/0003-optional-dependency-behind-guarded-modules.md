# ADR 0003: An optional dependency is reached only from modules that exist when it is loaded

- Status: accepted
- Date: 2026-12-21
- Decision makers: the owner
- Links: [mishka_commerce ADR 0016](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0016-automation-only-behind-guarded-modules.md)

## Context

Mishka Automation, and any other optional package, may be missing: the extension must compile and run without it.

## Decision drivers

- Compile and run without the package
- No dead switch in a page

## Considered options

- **A stored draft resource and a hard dependency** — pros: one code path; cons: keeps model output nobody needs; the package is then required; why it lost: the package must stay optional.

## Decision

We will keep every module that uses the package under one folder and define it only when `Code.ensure_loaded?/1` holds at compile time; what needs no module of it is plain maps on its events. Pages ask one function whether it is usable. A draft is returned to the page, never stored, and accepting it runs the ordinary action as the person.

## Consequences

- **Positive**: the extension works without the package
- **Negative**: two builds to check
- **Obligations**: CI compiles with and without the dependency

## Confirmation

CI compiles both ways.
