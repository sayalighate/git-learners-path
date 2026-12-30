# Lesson 08: Rebase and undo

**Goal:** tidy history and recover from mistakes safely.
**Branch:** `track/lesson-08` · **PR:** #8 · **Blocked by:** lesson 07 merged

## Concepts
| Command | What it does | Safe on pushed commits? |
|---|---|---|
| `git restore <file>` | Discards uncommitted changes in a file | n/a |
| `git restore --staged <file>` | Unstages a file and keeps the changes | n/a |
| `git commit --amend` | Rewrites the last commit | No |
| `git revert <commit>` | Adds a new commit that undoes `<commit>` | **Yes** |
| `git reset --soft/--mixed/--hard <commit>` | Moves the branch pointer | No |
| `git rebase` | Replays commits on a new base | No |
| `git reflog` | Lists everywhere `HEAD` has been, so you can recover "lost" commits | n/a |

**Rule:** never rewrite (amend, reset, rebase) commits you have already pushed and others may have pulled. Use `revert` instead.

## Steps

### 1. Get the lesson branch
```bash
git switch main
git pull
git fetch origin
git switch track/lesson-08
git merge main
git push                         # publish it, so the PR only shows your new work
mkdir -p practice/08
```

### 2. Undo uncommitted work
```bash
echo "oops" > practice/08/notes.txt
git add practice/08/notes.txt
git restore --staged practice/08/notes.txt   # unstage it
git status                                   # untracked again
rm practice/08/notes.txt
```

### 3. Fix the last commit before pushing (amend)
```bash
echo "draft" > practice/08/amend.txt
git add practice/08/amend.txt
git commit -m "Add amnd.txt"                 # typo in the message
git commit --amend -m "Add amend.txt"        # fixed. Do this ONLY before pushing
git log --oneline -2
```

### 4. Squash 3 commits with interactive rebase (local commits only)
```bash
for i in 1 2 3; do echo "step $i" >> practice/08/squash.txt; git add practice/08/squash.txt; git commit -m "WIP $i"; done
git log --oneline -4
git rebase -i HEAD~3
```
The editor shows 3 lines. Keep `pick` on the first line and change the other two to `squash` (or `s`):
```
pick   aaa1111 WIP 1
squash bbb2222 WIP 2
squash ccc3333 WIP 3
```
Save and close the editor. In vim, press `Esc` then type `:wq` and Enter. A second editor opens for the message. Write `Add squash.txt in 3 steps`, then save and close.
```bash
git log --oneline -3             # one commit instead of three
```
Without an editor, this gives the same result:
```bash
git reset --soft HEAD~3 && git commit -m "Add squash.txt in 3 steps"
```

### 5. Undo a pushed commit safely (revert)
```bash
echo "bad change" > practice/08/bad.txt
git add practice/08/bad.txt
git commit -m "Add a bad change"
git push
git revert HEAD --no-edit        # new commit that removes bad.txt
git push
git log --oneline -3             # both commits remain in history
```

### 6. Throw away a commit and recover it with reflog
```bash
echo "precious" > practice/08/lost.txt
git add practice/08/lost.txt
git commit -m "Add lost.txt"
git reset --hard HEAD~1          # commit "gone", file deleted
ls practice/08                   # no lost.txt
git reflog -5                    # find the line "commit: Add lost.txt", e.g. abc1234
git cherry-pick <hash-from-reflog>
ls practice/08                   # lost.txt is back
```

### 7. Rebase a branch onto a newer base
```bash
git switch -c practice/08-rebase
echo "feature" > practice/08/feature.txt
git add practice/08/feature.txt
git commit -m "Feature work"
git switch track/lesson-08
echo "base moved" > practice/08/base.txt
git add practice/08/base.txt
git commit -m "Base moved on"
git switch practice/08-rebase
git rebase track/lesson-08       # replay "Feature work" on top
git log --oneline --graph -4     # straight line, no merge commit
git switch track/lesson-08
git merge practice/08-rebase     # fast-forward
git branch -d practice/08-rebase
```

### 8. Submission, checklist, push
```bash
mkdir -p submissions/08
cat > submissions/08/<username>.md <<'EOF'
# Lesson 08
- revert vs reset: ...
- When rebase is safe: ...
- How reflog saved me: ...
EOF
git add submissions/08
git commit -m "Add lesson 08 submission"
```
Tick every `L08.` box in `CHECKLIST.md`, then:
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 08 checklist"
git push
```
If `git push` is rejected here, you rewrote something that was already pushed. Run `git pull --rebase`, then `git push`. Do not force-push.

In PR #8: **Ready for review**, tick the boxes, comment, merge with **Create a merge commit**. You have finished the path.

## Done when
- [ ] `lesson-gate` is green on PR #8
- [ ] PR #8 is merged with a merge commit

## Stuck?
| Problem | Fix |
|---|---|
| Rebase went wrong | `git rebase --abort` returns you to the state before it started. |
| Rebase stopped on a conflict | Fix the file, `git add <file>`, then `git rebase --continue`. |
| Reset the wrong thing | `git reflog`, then `git reset --hard <hash-before-mistake>`. |
