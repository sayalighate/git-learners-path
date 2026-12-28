# Lesson 06: Issues

**Goal:** track work with GitHub Issues and link it to commits.

## Concepts
- An issue is a task, bug, or question. Labels, assignees, and milestones organize them.
- `Closes #12` in a PR description or commit message closes the issue on merge.

## Do it
1. Enable Issues on your fork (Settings > Features).
2. Create an issue using the **Learning task** template. Add a label.
3. `git switch main && git pull`, then `git switch -c lesson-06-issues`.
4. In `submissions/06/<username>.md` write the issue number and link.
5. Reference it in your commit: `git commit -m "Add lesson 06 submission (refs #1)"`.
6. Tick the `L06` boxes, push, open a PR with `Closes #<n>` in the description, merge when green, and confirm the issue closed.