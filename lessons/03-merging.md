# Lesson 03: Merging

**Goal:** combine branches and read the result in history.

## Concepts
- Fast-forward merge: the branch pointer just moves.
- Three-way merge: Git creates a merge commit with two parents.

## Do it
1. Lesson 02 must be merged first (see PR #2). Then run `git fetch origin` and `git switch track/lesson-03`. This branch already exists and PR #3 is open for it.
2. Create `feature-ff` from this branch, add one commit, switch back, and `git merge feature-ff`. Observe the fast-forward.
3. Create `feature-x` and make a commit. Go back to `track/lesson-03`, make a different commit, then `git merge --no-ff feature-x`.
4. View the graph: `git log --oneline --graph --all`.
5. In `submissions/03/<username>.md` paste the graph output and explain which merge was fast-forward and which was not.
6. Tick the `L03` boxes, commit, push, tick the boxes in the description of PR #3, mark it ready for review, merge when green.