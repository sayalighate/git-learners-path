# Getting started

1. Install [Git](https://git-scm.com/downloads) and create a [GitHub](https://github.com) account.
2. **Fork** this repo (button at the top right). Work in your fork so you can merge your own PRs.
3. In your fork open **Actions** and enable workflows.
4. Clone your fork and open it in a terminal.
5. Read [PATH.md](PATH.md) and start with lesson 01.

## Opening your first PR (before lesson 05 teaches it)
```
git push -u origin lesson-01-first-commit
```
Git prints a link, or GitHub shows a **Compare & pull request** banner. Make sure the base is **your fork's** `main`, not the original repo.

## If the gate fails
Open the failed check and read the red message. It tells you which lesson is missing, which file is missing, or how many checklist boxes are unticked.

## Maintainer note: enforce the gate
In the repo go to Settings > Branches > add a rule for `main` that requires the `lesson-gate` status check before merging. Without it the check still reports red, but GitHub does not block the merge button.