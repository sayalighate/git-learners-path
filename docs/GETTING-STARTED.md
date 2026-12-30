# Getting started

1. Install [Git](https://git-scm.com/downloads) and create a [GitHub](https://github.com) account.
2. Clone this repo: `git clone https://github.com/sayalighate/git-learners-path.git`.
3. Read [PATH.md](PATH.md) and start with lesson 01.

## How the PRs work
Eight PRs are already open, one per lesson, on branches `track/lesson-01` to `track/lesson-08`. Each lesson says which branch to switch to. Commit your work there and run `git push`. The matching PR updates by itself. Tick the boxes in the PR description, comment on it, and merge it. Lesson N+1 is a draft and stays blocked until lesson N is merged. Use a merge commit (not squash) so the next branch stays clean.

If you work in your own fork, the PRs do not exist there. Push the same `track/lesson-NN` branch names to your fork and open the PRs yourself.

## If the gate fails
Open the failed check and read the red message. It tells you which lesson is missing, which file is missing, or how many checklist boxes are unticked.

## Maintainer note: enforce the gate
In the repo go to Settings > Branches > add a rule for `main` that requires the `lesson-gate` status check before merging. Without it the check still reports red, but GitHub does not block the merge button.