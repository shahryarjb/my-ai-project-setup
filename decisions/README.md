# Decisions that hold for any Mishka CMS extension

Each one is rewritten from a public repo into [the template](../project/docs/adr/adr-template.md). A project that follows
one copies it into its own `docs/adr/` with its own next number and adds its line there; one that does otherwise writes
its own ADR with the reason.

| Number | Decision | Status | Public repo that has it |
|---|---|---|---|
| [0001](0001-one-folder-per-area.md) | Each area has its own folder, and shared files only fold what areas give | accepted | mishka_commerce ADR 0003 |
| [0002](0002-personal-data-stays-out-of-the-event-log.md) | Personal data stays out of the event log | accepted | mishka_commerce ADR 0012 |
| [0003](0003-optional-dependency-behind-guarded-modules.md) | An optional dependency is reached only from modules that exist when it is loaded | accepted | mishka_commerce ADR 0016 |
| [0004](0004-admin-tables-and-forms-are-gervazs.md) | Admin tables and forms are mishka_gervaz's; a public form is a kit component | accepted | mishka_commerce ADR 0018 |
| [0005](0005-a-plugins-block-falls-silent-when-off.md) | A plugin's block is a kind, and draws nothing when its plugin is off | accepted | mishka_commerce ADR 0044 |
| [0006](0006-an-email-is-a-row-before-it-is-sent.md) | An email is a row before it is sent | accepted | mishka_commerce ADR 0051 |
| [0007](0007-english-only-the-site-translates.md) | An extension brings English alone; the site translates | accepted | mishka_commerce ADR 0060 |
| [0008](0008-every-page-a-visitor-sees-is-a-page-of-the-site.md) | Every page a visitor sees is a page of the site | accepted | mishka_commerce ADR 0066 |
| [0009](0009-what-happened-is-a-row-before-it-is-told.md) | What happened is a row before it is told outside | accepted | mishka_commerce ADR 0080 |
| [0010](0010-a-secret-is-sealed-for-its-place.md) | A secret is sealed for its place | accepted | mishka_commerce ADR 0083 |
| [0011](0011-a-formula-like-cell-is-defused.md) | A cell that looks like a formula gets an apostrophe that comes off again | accepted | mishka_commerce ADR 0112 |
