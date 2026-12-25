# Rules for who works in this repo

This repo holds the files other projects take for their agents. It is public.

- Never write the name, code, text or detail of a private repo, a local path, an e-mail address, a password or a key.
- General text is copied word for word and in full. Never shorten, merge or summarise it on the way in.
- A project's own words are a placeholder or a `FIT` line, never a real product's.
- `project/` holds what every project gets; what only some need goes to `optional/` with a line saying when.
- After a change: `bin/nothing-lost`, `bash -n bin/setup bin/check bin/lib.sh`, `bin/setup` into an empty folder, no placeholder left, `reuse lint`.
- A new or removed file of `project/` gets its line in `bin/files.tsv`.
- Never push to `master` without the owner. A change that comes from work in another project is a branch and a PR; the owner merges it.
