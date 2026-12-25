# ADR 0008: Every page a visitor sees is a page of the site

- Status: accepted
- Date: 2026-12-24
- Decision makers: the owner
- Links: [mishka_commerce ADR 0066](https://github.com/mishka-group/mishka_commerce/blob/master/docs/adr/0066-every-page-a-visitor-sees-is-a-page-of-the-site.md)

## Context

Pages behind the links of an email were drawn by a module: HTML, colours and order were code the site owner could not change.

## Decision drivers

- The owner of a site changes every page in the builder
- One way, as the blog and documents have

## Considered options

- **A controller or LiveView that draws the page** — pros: quick to write; cons: the owner can change nothing; why it lost: the owner refused it.
- **A dead link as a block on the page** — pros: one page for both; cons: answers 200 and can be removed; why it lost: the runtime has its own 404.

## Decision

We will bring each visitor page as rows of the CMS: a path and kit blocks, found by the `record` in its `extra`, never by its path, fed by a plugin on `runtime:page:source`. Our own address may answer only with a press (POST then 303), a hop, a redirect or a file. A page opened by a key names it `:token`, a GET changes nothing and the headers keep it out of caches and indexes.

## Consequences

- **Positive**: pages are editable
- **Negative**: more setup rows
- **Obligations**: a list of the allowed addresses, each with its reason

## Confirmation

A test refuses a LiveView route and a controller that draws.
