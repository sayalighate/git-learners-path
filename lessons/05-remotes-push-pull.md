# Lesson 05: Remotes, push, pull, fetch

**Goal:** sync your local repo with GitHub.
**Branch:** `track/lesson-05` · **PR:** #5 · **Blocked by:** lesson 04 merged

## Concepts
- A **remote** is a named URL. `origin` is the repo you cloned.
- `upstream` is the usual name for the original repo when you work in a fork.
- `git fetch` downloads commits, without changing your files.
- `git pull` is `fetch` + `merge`.
- `git push` uploads your commits.
- `origin/main` is your local copy of where `main` was on GitHub at the last fetch.

## Steps

### 1. Get the lesson branch
```bash
git switch main
git pull
git fetch origin
git switch track/lesson-05
git merge main
git push                         # publish it, so the PR only shows your new work
```

### 2. Inspect remotes
```bash
git remote -v                    # origin URLs for fetch and push
git remote show origin           # branches and tracking info
git branch -vv                   # which remote branch each local branch tracks
```

### 3. Add a second remote
In a fork, you add the original repo as `upstream`. Here we add the same URL just to practice:
```bash
git remote add upstream https://github.com/sayalighate/git-learners-path.git
git remote -v
git fetch upstream
git log --oneline -3 upstream/main
```

### 4. Fetch versus pull
Edit a file on GitHub's website:
1. Open the repo on GitHub and switch the branch dropdown to `track/lesson-05`.
2. Open `progress/lesson-05.md` and click the pencil icon.
3. Change `Status: not started` to `Status: in progress`.
4. Click **Commit changes** and commit directly to `track/lesson-05`.

Then bring the change down:
```bash
git fetch origin
git status                       # "Your branch is behind 'origin/track/lesson-05' by 1 commit"
git log --oneline HEAD..origin/track/lesson-05   # commits you do not have yet
cat progress/lesson-05.md        # still old: fetch does not change files
git pull                         # now merge them in
cat progress/lesson-05.md        # updated
```

### 5. Push a new branch with -u
```bash
git switch -c practice/05-<username>
mkdir -p practice/05
echo "push practice" > practice/05/<username>.txt
git add practice/05
git commit -m "Practice push"
git push -u origin practice/05-<username>   # -u sets the tracking branch
git branch -vv                              # shows [origin/practice/05-<username>]
git push                                    # later pushes need no arguments
```

### 6. Delete the practice branch locally and on GitHub
```bash
git switch track/lesson-05
git branch -D practice/05-<username>
git push origin --delete practice/05-<username>
git fetch --prune                # drop stale remote-tracking branches
git remote remove upstream       # clean up the practice remote
```

### 7. Submission, checklist, push
```bash
mkdir -p submissions/05
cat > submissions/05/<username>.md <<'EOF'
# Lesson 05
- fetch: ...
- pull: ...
- push: ...
- what -u does: ...
EOF
git add submissions/05
git commit -m "Add lesson 05 submission"
```
Tick every `L05.` box in `CHECKLIST.md`, then:
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 05 checklist"
git push
```
In PR #5: **Ready for review**, tick the boxes, comment, merge with **Create a merge commit**.

## Done when
- [ ] `lesson-gate` is green on PR #5
- [ ] PR #5 is merged with a merge commit

## Stuck?
| Problem | Fix |
|---|---|
| `rejected ... fetch first` | Someone pushed before you: `git pull`, then `git push`. |
| `remote upstream already exists` | `git remote remove upstream`, then retry. |
| `fatal: The current branch has no upstream branch` | Use `git push -u origin <branch>`. |
