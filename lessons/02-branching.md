# Lesson 02: Branching

**Goal:** work in isolation without touching `main`.

## Concepts
- A branch is a movable pointer to a commit. `HEAD` points to the branch you are on.
- Branch names in this path follow `lesson-NN-topic`.

## Do it
1. `git switch main && git pull` to start from the latest main (lesson 01 must be merged).
2. `git switch -c lesson-02-branching`.
3. Create two more branches, `practice-a` and `practice-b`, with `git branch`. List them with `git branch -vv`.
4. On `practice-a` add a file `a.txt` and commit. Switch to `practice-b` and confirm `a.txt` is not there.
5. Delete both practice branches with `git branch -d` (you may need `-D` for unmerged ones; note why).
6. On `lesson-02-branching` create `submissions/02/<username>.md` listing the commands you used and what each did.
7. Tick the `L02` boxes, commit, push, open a PR, merge when green.