# Browser tests

For a project with LiveView pages that wants repeatable browser tests in CI. Consider it for every LiveView project;
skip it only when the owner's Chrome check is the only browser check the project wants. Add to the hard rules of `AGENTS.md`.

- **Browser tests in CI, not the owner's e2e**: a user-visible change is still checked in the owner's Chrome
  (`docs/agents/working.md`, "A browser check"); `phoenix_test_playwright` writes the repeatable case for what must never
  break. It never replaces that check.
- **Only in tests**: `phoenix_test_playwright` is `only: :test, runtime: false`; no browser starts for a test that does not
  use `PhoenixTest.Playwright.Case`.
- **A selector is a `data-testid`** on every control; a text look-up is for what a visitor reads.
- **No sleep and no timeout**: wait on what the page shows, and fix the page if nothing shows.
- **A failed CI browser test keeps its trace or screenshot**: read it before changing code.

The guide: [../docs/agents/browser-tests.md](../docs/agents/browser-tests.md).
