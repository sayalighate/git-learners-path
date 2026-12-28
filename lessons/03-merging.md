# Lesson 03: Merging

**Goal:** combine branches and read the result in history.

## Concepts
- Fast-forward merge: the branch pointer just moves.
- Three-way merge: Git creates a merge commit with two parents.

## Do it
1. `git switch main && git pull`, then `git switch -c lesson-03-merging`.
2. Create `feature-ff` from this branch, add one commit, switch back, and `git merge feature-ff`. Observe the fast-forward.
3. Create `feature-x` and make a commit. Go back to `lesson-03-merging`, make a different commit, then `git merge --no-ff feature-x`.
4. View the graph: `git log --oneline --graph --all`.
5. In `submissions/03/<username>.md` paste the graph output and explain which merge was fast-forward and which was not.
6. Tick the `L03` boxes, commit, push, open a PR, merge when green.