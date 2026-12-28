# Lesson 01: Your first commit

**Goal:** understand the working directory, staging area, and commit history.

## Concepts
- Working directory -> `git add` -> staging area -> `git commit` -> history.
- A commit is a snapshot with a message, author, and parent.

## Do it
1. Fork this repo on GitHub and clone your fork: `git clone <your-fork-url>`.
2. Set your identity: `git config user.name "Your Name"` and `git config user.email "you@example.com"`.
3. Create a branch: `git switch -c lesson-01-first-commit`.
4. Create `submissions/01/<your-github-username>.md` with one sentence about why you are learning Git.
5. Run `git status`, then `git add`, then `git commit -m "Add lesson 01 submission"`.
6. Run `git log --oneline` and `git diff HEAD~1` to inspect your commit.
7. Tick the `L01` boxes in `CHECKLIST.md` and commit that too.
8. Push and open a PR into **your fork's** `main` (see docs/GETTING-STARTED.md).

## Done when
The `lesson-gate` check is green on your PR and you have merged it.