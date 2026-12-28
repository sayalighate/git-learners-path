# Lesson 08: Rebase and undo

**Goal:** tidy history and recover from mistakes safely.

## Concepts
- `rebase` replays your commits on a new base. Never rebase commits others already pulled.
- `restore` discards working changes, `revert` adds a commit that undoes another, `reset` moves a branch, `reflog` finds lost commits.

## Do it
1. `git switch main && git pull`, then `git switch -c lesson-08-rebase-undo`.
2. Make three small commits, then `git rebase -i HEAD~3` and squash them into one.
3. Make a bad commit and undo it with `git revert HEAD`.
4. Do `git reset --hard HEAD~1` on a throwaway commit, then recover it using `git reflog`.
5. In `submissions/08/<username>.md` explain when to use revert versus reset.
6. Tick the `L08` boxes, push, open a PR, merge when green. You have finished the path.