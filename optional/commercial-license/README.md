# The commercial licence

[`LICENSES/LicenseRef-Mishka-Commercial.txt`](../../LICENSES/LicenseRef-Mishka-Commercial.txt) is Mishka's own licence for an
extension that is **sold**. Its text is the one of Mishka File Seller. No other file here is under it.

| The project is | Licence |
|---|---|
| open source: public repo, on Hex, free for everyone (Blog, Document, Automation, Commerce) | **Apache-2.0**, what `bin/setup` gives |
| sold: private repo, only for people who bought it | **LicenseRef-Mishka-Commercial**, the steps below |
| not decided yet | ask the owner; never choose, and never change a licence that is there |

A buyer may use it for life on any number of their own sites and their clients' sites, change it for that use, and gets new
versions for six months. They may not resell, share or publish it, or offer it as a service.

## Use it in a project

1. Copy [`commercial.txt`](commercial.txt) from this folder to the project's `LICENSE` and to its `LICENSES/LicenseRef-Mishka-Commercial.txt`,
   and write the project's name in place of `{{NAME}}` in both.
2. In `REUSE.toml`, the project's own block names `LicenseRef-Mishka-Commercial` as its licence. The blocks of the
   copied skills keep MIT and Apache-2.0, and so do `LICENSES/MIT.txt` and `LICENSES/Apache-2.0.txt`: that work is not ours.
3. The SPDX header of every source file of the project names `LicenseRef-Mishka-Commercial`. A file taken from
   this setup keeps the Apache-2.0 header it came with.
4. In `AGENTS.md`, the rule on licences names this one in place of Apache-2.0. In the README: "Commercial, for license holders
   only. See LICENSE."
5. The repo is private and the package never goes to Hex: section 4.b forbids publishing the source.
6. `reuse lint` passes.

## Before the first sale

The text says itself that it is a draft no lawyer has checked. The country and the courts in section 11 are still to be filled
in by the owner. An agent never fills them in.
