# The learning path

Work through the lessons in order. Each lesson has its own branch (`track/lesson-NN`) and an open pull request (#1 to #8). The gate on lesson N stays red until lessons 1 to N-1 are merged into `main`.

Every lesson follows the same loop:
```bash
git switch main && git pull
git fetch origin
git switch track/lesson-NN
git merge main
git push
# ...lesson steps, commit as you go...
git push
```
Then tick the boxes in the PR, comment, and merge with **Create a merge commit**.

| # | Lesson | You will learn | Gate to pass |
|---|--------|----------------|--------------|
| 01 | [First commit](../lessons/01-first-commit.md) | add, commit, log, diff | none |
| 02 | [Branching](../lessons/02-branching.md) | branch, switch, delete | 01 merged |
| 03 | [Merging](../lessons/03-merging.md) | fast-forward, merge commit, graph | 02 merged |
| 04 | [Merge conflicts](../lessons/04-merge-conflicts.md) | markers, resolving | 03 merged |
| 05 | [Remotes, push, pull](../lessons/05-remotes-push-pull.md) | origin, upstream, fetch | 04 merged |
| 06 | [Issues](../lessons/06-issues.md) | issues, labels, Closes # | 05 merged |
| 07 | [Pull requests](../lessons/07-pull-requests.md) | draft, review, squash | 06 merged |
| 08 | [Rebase and undo](../lessons/08-rebase-and-undo.md) | rebase -i, revert, reflog | 07 merged |

Track progress in [CHECKLIST.md](../CHECKLIST.md).

## How the gate works
`.github/workflows/lesson-gate.yml` runs `scripts/check-lesson.sh` on every PR from a `track/lesson-NN` branch. It reads the lesson number from the branch name (`track/lesson-03` is lesson 03) and fails unless:

1. Every earlier lesson has a `submissions/NN/*.md` file already on `main`, which means its PR was merged.
2. This PR adds `submissions/NN/<username>.md`.
3. Every `LNN.x` box for this lesson is ticked in `CHECKLIST.md`.
4. `scripts/checks/NN.sh`, if present, exits 0.