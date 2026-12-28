# Lesson 05: Remotes, push, pull, fetch

**Goal:** sync your local repo with GitHub.

## Concepts
- A remote is a named URL (`origin` = your fork). `upstream` conventionally names the original repo.
- `fetch` downloads, `pull` = fetch + merge, `push` uploads.

## Do it
1. `git switch main && git pull`, then `git switch -c lesson-05-remotes`.
2. `git remote -v`. Add the original repo: `git remote add upstream https://github.com/sayalighate/git-learners-path.git`.
3. `git fetch upstream` and `git log upstream/main --oneline`.
4. Push your branch with `git push -u origin lesson-05-remotes`. Explain what `-u` does.
5. Edit a file on GitHub's web UI on a different branch, then `git fetch` and `git pull` to bring it down.
6. In `submissions/05/<username>.md` write the difference between fetch, pull, and push in your own words.
7. Tick the `L05` boxes, open a PR, merge when green.