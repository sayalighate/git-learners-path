# Getting started

## 1. Install the tools
- [Git](https://git-scm.com/downloads). On Windows this also installs **Git Bash**. Use Git Bash for every command in the lessons.
- A [GitHub](https://github.com) account.
- Optional: [GitHub CLI](https://cli.github.com/), used in lessons 06 and 07.

Check the install:
```bash
git --version
gh --version        # optional
```

## 2. One-time setup
```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global pull.rebase false     # git pull merges, which is what the lessons expect
gh auth login                             # optional, only if you installed gh
```

## 3. Clone and start
```bash
git clone https://github.com/sayalighate/git-learners-path.git
cd git-learners-path
git fetch origin
git switch track/lesson-01
```
Then open [lessons/01-first-commit.md](../lessons/01-first-commit.md). The full roadmap is in [PATH.md](PATH.md).

## How the PRs work
Eight PRs are already open, one per lesson, on branches `track/lesson-01` to `track/lesson-08`.

- Each lesson tells you which branch to switch to. Commit on that branch and run `git push`. The matching PR updates by itself.
- Track progress in two places: the `CHECKLIST.md` boxes, which the gate checks, and the boxes in the PR description, which are for you and your reviewers.
- Use PR comments for questions, notes, and what you learned.
- Lessons 02 to 08 start as drafts. Their gate stays red until every earlier lesson is merged into `main`. When a PR merges, GitHub retargets the next PR to `main`.
- Always merge lesson PRs with **Create a merge commit**. Squash or rebase merges rewrite commits that the next branch depends on.

If you work in your own fork, the PRs do not exist there. Push the same `track/lesson-NN` branch names to your fork and open the PRs yourself.

## If the gate fails
Open the failed check and read the red message. It tells you which earlier lesson is not merged, which submission file is missing, or how many checklist boxes are unticked. Fix it, commit, and `git push`. The check reruns on every push.

## If `git push` is rejected
```bash
git pull            # merge what is on GitHub into your branch
git push
```
This usually happens after an edit on the GitHub website or after `git commit --amend` on a pushed commit. Do not use `git push --force` in this course.

## Maintainer note: enforce the gate
In the repo go to Settings > Branches and add a rule for `main` that requires the `lesson-gate` status check before merging. Without the rule the check still reports red, but GitHub does not block the merge button.
