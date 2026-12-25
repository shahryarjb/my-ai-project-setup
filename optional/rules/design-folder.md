# The design folder

For a project with a clickable design. Add this section to `docs/agents/working.md`, and to `AGENTS.md` the line "the
design is in `develop/`; a page's issue wins over the design".

## The design and its checks

- Open `develop/{{APP}}_design/site/index.html`.
- In `develop/{{APP}}_design/<kit folder>`: `node test.mjs static` (rules on the built files), `node test.mjs smoke`
  (presses every control), `node check.mjs [Board ...]` (the deep checks). How to build it is in the design's
  `README.md`.
