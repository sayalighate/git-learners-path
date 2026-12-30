# Lesson 06: Issues

**Goal:** track work with GitHub Issues and link it to commits and PRs.
**Branch:** `track/lesson-06` · **PR:** #6 · **Blocked by:** lesson 05 merged

## Concepts
- An issue is a task, bug, or question. Labels, assignees, and milestones organize issues.
- `#12` in a commit message or comment links to issue 12.
- `Closes #12` (also `Fixes`, `Resolves`) in a PR description closes issue 12 when the PR is merged into `main`.

## Steps

### 1. Get the lesson branch
```bash
git switch main
git pull
git fetch origin
git switch track/lesson-06
git merge main
git push                         # publish it, so the PR only shows your new work
```

### 2. Create an issue on GitHub
1. Go to the **Issues** tab and click **New issue**.
2. Choose the **Learning task** template.
3. Title: `Lesson 06 practice - <username>`.
4. Fill in the sections, assign yourself (**Assignees → assign yourself**), and check that the `learning` label is set.
5. Click **Create**, then note the number, for example `#9`.

Or use the GitHub CLI (optional):
```bash
gh issue create --title "Lesson 06 practice - <username>" --label learning --assignee @me --body "Practice issue for lesson 06"
gh issue list
```

### 3. Comment on the issue
Add a comment such as "Starting work on this." To mention someone, use `@username`.

### 4. Reference the issue in commits
```bash
mkdir -p submissions/06
cat > submissions/06/<username>.md <<'EOF'
# Lesson 06
- My issue: #<number>
- Difference between "refs #N" and "Closes #N": ...
EOF
git add submissions/06
git commit -m "Add lesson 06 submission (refs #<number>)"
git push
```
Open the issue. GitHub now shows your commit in the issue timeline.

### 5. Link the issue to PR #6
Edit PR #6's description and add this line at the bottom:
```
Closes #<number>
```
The issue sidebar now lists PR #6 under **Development**.

### 6. Checklist, push, merge
Tick every `L06.` box in `CHECKLIST.md`, then:
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 06 checklist"
git push
```
In PR #6: **Ready for review**, tick the boxes, and merge with **Create a merge commit**.

> `Closes #N` only acts when the PR merges into the default branch (`main`). If PR #6 still targets `track/lesson-05`, merge PR #5 first so GitHub retargets #6 to `main`.

Check the result:
```bash
gh issue view <number>           # State: CLOSED
```

## Done when
- [ ] `lesson-gate` is green on PR #6
- [ ] PR #6 is merged and your issue closed automatically

## Stuck?
| Problem | Fix |
|---|---|
| No Issues tab | Settings → General → Features → tick **Issues**. |
| Issue did not close | Check that the PR base was `main` and that the line says exactly `Closes #N`. Close it by hand and note why in a comment. |
