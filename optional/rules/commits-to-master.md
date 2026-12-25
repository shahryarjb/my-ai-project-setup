# Commits go to master

For a repo whose owner says so, by name and date. Replace "Where a change goes" and the branch lines of
"Commits and the end of a task" in `AGENTS.md`:

- Work in this repo is committed and pushed to `master`, with no PR (<!-- FIT: owner and date -->; this stands over the
  skill's "one open PR per repo"). A fix in any other repo goes on that repo's one open PR, or on one new branch, pushed
  with its PR, when none is open; the owner merges it.
- Here a task is commits on `master`, pushed once `mix ci` passes; in any other repo it is commits on the repo's one open
  PR. Staged by path; never amend, force-push or rebase what is pushed: others build on it.
- Only the owner merges, releases or deploys.
- `.claude/hooks/block-dangerous-git.sh` refuses `git push`; the owner lifts that for this repo or pushes himself.
