# Lesson 01: Your first commit

**Goal:** understand the working directory, the staging area, and commit history.
**Branch:** `track/lesson-01` · **PR:** #1 · **Blocked by:** nothing

> Run every command in **Git Bash** on Windows, or Terminal on macOS/Linux. Replace `<username>` with your GitHub username.

## Concepts
- Files move: working directory → `git add` → staging area → `git commit` → history.
- A commit is a snapshot with a message, an author, and a parent commit.

## Steps

### 1. Clone the repo and enter it
```bash
git clone https://github.com/sayalighate/git-learners-path.git
cd git-learners-path
```

### 2. Tell Git who you are (once per machine)
```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --list --show-origin | grep user     # check it worked
```

### 3. Switch to the lesson branch
```bash
git fetch origin
git switch track/lesson-01
git branch --show-current        # should print: track/lesson-01
```

### 4. Create a file and look at the status
```bash
mkdir -p submissions/01
echo "I am learning Git because ..." > submissions/01/<username>.md
git status                       # file is "Untracked"
```

### 5. Stage it and commit it
```bash
git add submissions/01/<username>.md
git status                       # file is now "Changes to be committed"
git commit -m "Add lesson 01 submission"
```

### 6. Inspect history
```bash
git log --oneline                # one line per commit
git log -1 --stat                # last commit with the files it changed
git show HEAD                    # full diff of the last commit
```

### 7. Make a second change and see the diff before committing
```bash
echo "My goal for this path: ..." >> submissions/01/<username>.md
git diff                         # unstaged changes
git add -p                       # stage interactively, answer y
git diff --staged                # what will be committed
git commit -m "Add my goal to lesson 01 submission"
```

### 8. Tick the checklist and push
Open `CHECKLIST.md`, change every `- [ ] L01.` to `- [x] L01.`, then:
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 01 checklist"
git push
```
Open PR #1 on GitHub. Your commits appear in the **Commits** tab. Tick the boxes in the PR description and leave a comment about what you learned.

### 9. Merge
When the `lesson-gate` check is green, click **Merge pull request → Create a merge commit**. Do **not** use squash or rebase, because the next lesson's branch depends on these commits.

## Done when
- [ ] `lesson-gate` is green on PR #1
- [ ] PR #1 is merged with a merge commit

## Stuck?
| Problem | Fix |
|---|---|
| `Author identity unknown` | Redo step 2. |
| `rejected ... non-fast-forward` on push | `git pull --rebase` then `git push`. |
| Gate says "tick every L01 item" | You missed a box in `CHECKLIST.md`. |
