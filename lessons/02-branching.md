# Lesson 02: Branching

**Goal:** work in isolation without touching `main`.

## Concepts
- A branch is a movable pointer to a commit. `HEAD` points to the branch you are on.
- Branch names in this path follow `track/lesson-NN`.

## Do it
1. Lesson 01 must be merged first (see PR #1). Then run `git fetch origin` and `git switch track/lesson-02`. This branch already exists and PR #2 is open for it.
2. Create two more branches, `practice-a` and `practice-b`, with `git branch`. List them with `git branch -vv`.
3. On `practice-a` add a file `a.txt` and commit. Switch to `practice-b` and confirm `a.txt` is not there.
4. Delete both practice branches with `git branch -d` (you may need `-D` for unmerged ones; note why).
5. On `track/lesson-02` create `submissions/02/<username>.md` listing the commands you used and what each did.
6. Tick the `L02` boxes, commit, push, tick the boxes in the description of PR #2, mark it ready for review, merge when green.