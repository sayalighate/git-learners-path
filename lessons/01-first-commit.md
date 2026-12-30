# Lesson 01: Your first commit

**Goal:** understand the working directory, staging area, and commit history.

## Concepts
- Working directory -> `git add` -> staging area -> `git commit` -> history.
- A commit is a snapshot with a message, author, and parent.

## Do it
1. Clone the repo that holds the PRs: `git clone https://github.com/sayalighate/git-learners-path.git` (or your fork, if you push the same branch names there).
2. Set your identity: `git config user.name "Your Name"` and `git config user.email "you@example.com"`.
3. Switch to the lesson branch: `git fetch origin` then `git switch track/lesson-01`. PR #1 is already open for it.
4. Create `submissions/01/<your-github-username>.md` with one sentence about why you are learning Git.
5. Run `git status`, then `git add`, then `git commit -m "Add lesson 01 submission"`.
6. Run `git log --oneline` and `git diff HEAD~1` to inspect your commit.
7. Tick the `L01` boxes in `CHECKLIST.md` and commit that too.
8. Push with `git push`. PR #1 updates by itself. Tick the boxes in its description, mark it ready for review, and merge it when the `lesson-gate` check is green.

## Done when
The `lesson-gate` check is green on PR #1 and you have merged it.