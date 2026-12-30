# Lesson 03: Merging

**Goal:** combine branches and read the result in history.
**Branch:** `track/lesson-03` · **PR:** #3 · **Blocked by:** lesson 02 merged

## Concepts
- **Fast-forward:** the target branch has no new commits, so Git just moves the pointer.
- **Three-way merge:** both branches have new commits, so Git creates a merge commit with two parents.

## Steps

### 1. Get the lesson branch
```bash
git switch main
git pull
git fetch origin
git switch track/lesson-03
git merge main
git push                         # publish it, so the PR only shows your new work
mkdir -p practice/03
```

### 2. Fast-forward merge
```bash
git switch -c feature-ff
echo "fast-forward line" > practice/03/ff.txt
git add practice/03/ff.txt
git commit -m "Add ff.txt"

git switch track/lesson-03
git merge feature-ff             # output says "Fast-forward"
git log --oneline -3             # no merge commit was created
git branch -d feature-ff
```

### 3. Three-way merge
```bash
git switch -c feature-x
echo "from feature-x" > practice/03/x.txt
git add practice/03/x.txt
git commit -m "Add x.txt on feature-x"

git switch track/lesson-03
echo "from lesson branch" > practice/03/main-side.txt
git add practice/03/main-side.txt
git commit -m "Add main-side.txt"

git merge feature-x -m "Merge feature-x into track/lesson-03"
git branch -d feature-x
```

### 4. Force a merge commit even when fast-forward is possible
```bash
git switch -c feature-noff
echo "no-ff" > practice/03/noff.txt
git add practice/03/noff.txt
git commit -m "Add noff.txt"
git switch track/lesson-03
git merge --no-ff feature-noff -m "Merge feature-noff with --no-ff"
git branch -d feature-noff
```

### 5. Read the graph
```bash
git log --oneline --graph -10
git log --merges --oneline -5    # only merge commits
git show --stat HEAD             # a merge commit has two parents
```

### 6. Submission, checklist, push
```bash
mkdir -p submissions/03
git log --oneline --graph -10 > submissions/03/<username>.md
echo "" >> submissions/03/<username>.md
echo "Fast-forward was: ...  Merge commit was: ..." >> submissions/03/<username>.md
git add submissions/03
git commit -m "Add lesson 03 submission"
```
Tick every `L03.` box in `CHECKLIST.md`, then:
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 03 checklist"
git push
```
In PR #3: **Ready for review**, tick the boxes, comment, merge with **Create a merge commit**.

## Done when
- [ ] `lesson-gate` is green on PR #3
- [ ] PR #3 is merged with a merge commit

## Stuck?
| Problem | Fix |
|---|---|
| An editor opens during merge | Save and close it. In vim type `:wq` then Enter. |
| `Automatic merge failed` | That is a conflict. See lesson 04, or run `git merge --abort`. |
