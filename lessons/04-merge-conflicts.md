# Lesson 04: Merge conflicts

**Goal:** resolve a conflict calmly.
**Branch:** `track/lesson-04` · **PR:** #4 · **Blocked by:** lesson 03 merged

## Concepts
- A conflict happens when two branches change the same lines.
- Git marks the conflict in the file:
  ```
  <<<<<<< HEAD
  your branch's version
  =======
  the other branch's version
  >>>>>>> side
  ```
- You edit the file, remove the markers, `git add` it, then commit.

## Steps

### 1. Get the lesson branch
```bash
git switch main
git pull
git fetch origin
git switch track/lesson-04
git merge main
git push                         # publish it, so the PR only shows your new work
mkdir -p practice/04
```

### 2. Create a shared starting point
```bash
echo "color: blue" > practice/04/conflict.txt
git add practice/04/conflict.txt
git commit -m "Add conflict.txt with blue"
```

### 3. Change the same line on two branches
```bash
git switch -c side
echo "color: green" > practice/04/conflict.txt
git commit -am "Change color to green on side"

git switch track/lesson-04
echo "color: red" > practice/04/conflict.txt
git commit -am "Change color to red on lesson branch"
```

### 4. Merge and hit the conflict
```bash
git merge side                   # CONFLICT (content): Merge conflict in practice/04/conflict.txt
git status                       # "both modified"
cat practice/04/conflict.txt     # see the markers
git diff                         # conflict view
```

### 5. Resolve it
Open `practice/04/conflict.txt` in an editor and replace everything with the value you want, for example:
```
color: purple
```
Then finish the merge:
```bash
grep -n '<<<<<<<\|>>>>>>>' practice/04/conflict.txt   # must print nothing
git add practice/04/conflict.txt
git commit -m "Merge side, resolve color conflict"
git log --oneline --graph -5
git branch -d side
```

### 6. Practice backing out
```bash
git switch -c side2
echo "color: yellow" > practice/04/conflict.txt
git commit -am "yellow"
git switch track/lesson-04
echo "color: black" > practice/04/conflict.txt
git commit -am "black"
git merge side2                  # conflict again
git merge --abort                # back to before the merge, nothing lost
git status                       # clean
git branch -D side2
```

### 7. Submission, checklist, push
```bash
mkdir -p submissions/04
cat > submissions/04/<username>.md <<'EOF'
# Lesson 04
- What <<<<<<< ======= >>>>>>> mean: ...
- How I chose the final value: ...
- When I would use git merge --abort: ...
EOF
git add submissions/04
git commit -m "Add lesson 04 submission"
```
Tick every `L04.` box in `CHECKLIST.md`, then:
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 04 checklist"
git push
```
In PR #4: **Ready for review**, tick the boxes, comment, merge with **Create a merge commit**.

## Done when
- [ ] `lesson-gate` is green on PR #4
- [ ] PR #4 is merged with a merge commit

## Stuck?
| Problem | Fix |
|---|---|
| Committed with markers still in the file | Fix the file, then `git commit -am "Remove conflict markers"`. |
| Want to restart the merge | `git merge --abort`. |
| VS Code users | Click **Accept Current / Incoming / Both** above the conflict. |
