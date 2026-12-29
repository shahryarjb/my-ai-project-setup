# Browser tests with phoenix_test_playwright

For a project with LiveView pages that opts into the rule `browser-tests`: real Chromium (and Firefox when asked)
through [phoenix_test_playwright](https://hexdocs.pm/phoenix_test_playwright) (MIT, 0.20.0-rc.3). It is the most used
browser package for Phoenix (about 500k downloads), runs on a Playwright driver installed with no Node.js, and follows
Playwright's auto-waiting. Fluffy (same author, 1.0.0-rc.1) has one API across static, LiveView and browser tests; use it
only when the project wants that single API. Excessibility adds accessibility snapshots on top of it.

## When

- The change is a LiveView page, form, event or JS hook that only a browser shows: a hook's effect, a `phx-change`, a
  stream that grows on scroll, a dialog, a phone-width layout.
- The same flow runs in CI on every PR: sign in once per role, then the few user paths that must never break.
- Not for the owner's e2e check: that stays Claude in Chrome (`docs/agents/working.md`, "A browser check"). A browser
  test never replaces it, and is not a reason to skip it.

## Set up once

1. In `mix.exs`: `{:phoenix_test_playwright, "~> 0.20.0-rc.3", only: :test, runtime: false}`, then `mix deps.get`.
2. `MIX_ENV=test mix playwright.install chromium --with-deps` locally and in CI; cache the browser and driver
   directories the README names.
3. `config/test.exs`: `config :phoenix_test, otp_app: :{{APP}}`, and `server: true` on `{{MODULE}}Web.Endpoint`.
4. `test/test_helper.exs`: `Application.put_env(:phoenix_test, :base_url, {{MODULE}}Web.Endpoint.url())`.
5. A case module with `use PhoenixTest.Playwright.Case, async: true` and
   `parameterize: [Playwright.Test.parameters(name: "chromium", browser_name: :chromium)]`.
6. With Ash authentication, the LiveView session needs `on_mount_prepend` (the PhoenixTest.Playwright README, "Ecto
   Sandbox"); the SQL sandbox metadata travels in the browser's `User-Agent`.
7. The dependency ships usage rules: `mix usage_rules.sync` picks them up in `dependency-rules.md` (the project's
   `usage_rules` glob already matches it).

## Rules for the test

- Every control has a `data-testid`, as `docs/agents/testing.md` says; the case uses `data-testid` and reads text only
  for what a visitor reads.
- One sign-in per role: reuse the role's cookies or a signed-in setup instead of posting the form in every test; the
  CMS sign-in limiter resets its window on each refused try.
- `config :playwright, :test, trace: :retain_on_failure, screenshot: :only_on_failure`; a failed test prints how to
  open its trace (`mix playwright.cli show-trace ...`). Read it before guessing.
- Traces and screenshots go under `test-results/` and stay uncommitted; they hold what a person typed, so use test data
  and never paste a token or a real address into an issue.
- While a LiveView process still uses the sandbox the test can log `DBConnection.OwnershipError`: end on the page's
  final assertion, not a sleep.
- On CI one browser is enough; add Firefox only for a flow known to differ (date inputs, file upload, focus).

## Prove it

1. The new case fails on the old code for the reason it was written, then passes with the fix.
2. A unit or `Phoenix.LiveViewTest` case covers the logic where it can; the browser test covers only what the browser
   shows.
3. The owner's Chrome check still runs for the user-visible result and records what it saw.
