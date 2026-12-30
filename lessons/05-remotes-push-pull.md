# Lesson 05: Remotes, push, pull, fetch

**Goal:** sync your local repo with GitHub.

## Concepts
- A remote is a named URL (`origin` = the repo you cloned). `upstream` conventionally names the original repo.
- `fetch` downloads, `pull` = fetch + merge, `push` uploads.

## Do it
1. Lesson 04 must be merged first (see PR #4). Then run `git fetch origin` and `git switch track/lesson-05`. This branch already exists and PR #5 is open for it.
2. `git remote -v`. Add the original repo: `git remote add upstream https://github.com/sayalighate/git-learners-path.git`.
3. `git fetch upstream` and `git log upstream/main --oneline`.
4. Push your branch with `git push -u origin track/lesson-05`. Explain what `-u` does.
5. Edit a file on GitHub's web UI on a different branch, then `git fetch` and `git pull` to bring it down.
6. In `submissions/05/<username>.md` write the difference between fetch, pull, and push in your own words.
7. Tick the `L05` boxes, push, tick the boxes in the description of PR #5, mark it ready for review, merge when green.