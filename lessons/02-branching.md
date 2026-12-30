# Lesson 02: Branching

**Goal:** work in isolation without touching `main`.
**Branch:** `track/lesson-02` · **PR:** #2 · **Blocked by:** lesson 01 merged

> Run commands in Git Bash (Windows) or Terminal. Replace `<username>` with your GitHub username.

## Concepts
- A branch is a movable pointer to a commit. `HEAD` points to the branch you are on.
- Lesson branches here are named `track/lesson-NN`. Practice branches are throwaway.

## Steps

### 1. Get the lesson branch with the latest main
```bash
git switch main
git pull
git fetch origin
git switch track/lesson-02
git merge main                   # bring in lesson 01 (usually "Already up to date")
git push                         # publish it, so the PR only shows your new work
```

### 2. List and create branches
```bash
git branch                       # local branches, * marks the current one
git branch -a                    # local + remote branches
git branch practice-a            # create without switching
git switch -c practice-b         # create and switch in one step
git branch -vv                   # branches with their last commit
```

### 3. See that branches are isolated
```bash
git switch practice-a
mkdir -p practice/02
echo "only on practice-a" > practice/02/a.txt
git add practice/02/a.txt
git commit -m "Add a.txt on practice-a"
ls practice/02                   # a.txt is here

git switch practice-b
ls practice/02                   # error or empty: a.txt is NOT here
git log --oneline --all --graph  # see both branches
```

### 4. Rename and delete branches
```bash
git switch track/lesson-02
git branch -m practice-b practice-renamed   # rename
git branch -d practice-renamed              # deletes: it has no new commits
git branch -d practice-a                    # REFUSED: has unmerged commits
git branch -D practice-a                    # force delete
git branch                                  # only track/* and main remain
```

### 5. Write your submission
```bash
mkdir -p submissions/02
cat > submissions/02/<username>.md <<'EOF'
# Lesson 02
- git branch: ...
- git switch -c: ...
- git branch -d vs -D: ...
EOF
git add submissions/02
git commit -m "Add lesson 02 submission"
```

### 6. Tick the checklist and push
Change every `- [ ] L02.` to `- [x] L02.` in `CHECKLIST.md`.
```bash
git add CHECKLIST.md
git commit -m "Tick lesson 02 checklist"
git push
```
In PR #2: click **Ready for review**, tick the description boxes, comment, and merge with **Create a merge commit** when green.

## Done when
- [ ] `lesson-gate` is green on PR #2
- [ ] PR #2 is merged with a merge commit

## Stuck?
| Problem | Fix |
|---|---|
| `invalid reference: track/lesson-02` | Run `git fetch origin` first. |
| Gate says "Lesson 01 is not merged into main" | Merge PR #1 first. |
| `Your local changes would be overwritten` on switch | `git stash`, switch, then `git stash pop`. |
