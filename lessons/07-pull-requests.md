# Lesson 07: Pull requests

**Goal:** open, review, update, and merge a PR yourself.
**Branch:** `track/lesson-07` · **PR:** #7 · **Blocked by:** lesson 06 merged

## Concepts
- A PR compares a **head** branch with a **base** branch. The PR hosts discussion, reviews, and checks.
- A **draft** PR cannot be merged until you mark it ready.
- Merge options:
  - **Merge commit** keeps every commit and adds a merge commit.
  - **Squash** turns all commits into one.
  - **Rebase** replays the commits without a merge commit.
- In this course the lesson PRs (#1 to #8) always use **merge commit**. In this lesson you try **squash** on a separate practice PR.

## Steps

### 1. Get the lesson branch
```bash
git switch main
git pull
git fetch origin
git switch track/lesson-07
git merge main
git push                         # publish it, so the PR only shows your new work
```

### 2. Create a practice branch with a few commits
```bash
git switch -c practice/07-<username>
mkdir -p practice/07
echo "line 1" > practice/07/<username>.txt
git add practice/07
git commit -m "Practice: line 1"
echo "line 2" >> practice/07/<username>.txt
git commit -am "Practice: line 2"
git push -u origin practice/07-<username>
```

### 3. Open a draft PR into the lesson branch
On GitHub: **Compare & pull request**, set **base: `track/lesson-07`**, **compare: `practice/07-<username>`**, then choose **Create draft pull request**.

Or with the CLI:
```bash
gh pr create --draft --base track/lesson-07 --head practice/07-<username> --title "Practice PR - <username>" --body "Lesson 07 practice"
```

### 4. Review your own diff
1. Open the practice PR and go to **Files changed**.
2. Hover over a line, click the blue **+**, write a comment, and choose **Start a review**.
3. Click **Finish your review → Comment**.

### 5. Update the PR by pushing more commits
```bash
echo "line 3 after review" >> practice/07/<username>.txt
git commit -am "Practice: address review comment"
git push                         # the PR updates automatically
```

### 6. Mark ready and squash-merge the practice PR
Click **Ready for review**, then **Squash and merge**. All 3 commits become one.
```bash
gh pr list --state merged --base track/lesson-07   # optional check
```

### 7. Pull the result and compare histories
```bash
git switch track/lesson-07
git pull
git log --oneline --graph -6     # one squashed commit, not three
git branch -D practice/07-<username>
git push origin --delete practice/07-<username> 2>/dev/null || true
```

### 8. Submission, checklist, push
```bash
mkdir -p submissions/07
cat > submissions/07/<username>.md <<'EOF'
# Lesson 07
- When I would use merge commit: ...
- When I would use squash: ...
- When I would use rebase: ...
- Why the lesson PRs use merge commits: ...
EOF
git add submissions/07
git commit -m "Add lesson 07 submission"
```
Tick every `L07.` box in `CHECKLIST.md`, then:
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 07 checklist"
git push
```
In PR #7: **Ready for review**, tick the boxes, comment, merge with **Create a merge commit** (not squash).

## Done when
- [ ] The practice PR was squash-merged into `track/lesson-07`
- [ ] `lesson-gate` is green on PR #7, and PR #7 is merged with a merge commit

## Stuck?
| Problem | Fix |
|---|---|
| Practice PR targets `main` | Edit the PR and change the base to `track/lesson-07`. |
| No **Squash and merge** option | Use the arrow next to the merge button. If it is still missing, a repo admin must enable it in Settings → General → Pull Requests. |
