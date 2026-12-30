# Lesson 06: Issues

**Goal:** track work with GitHub Issues and link it to commits.

## Concepts
- An issue is a task, bug, or question. Labels, assignees, and milestones organize them.
- `Closes #12` in a PR description or commit message closes the issue on merge.

## Do it
1. Make sure Issues are enabled on the repo (Settings > Features).
2. Create an issue using the **Learning task** template. Add a label.
3. Lesson 05 must be merged first (see PR #5). Then run `git fetch origin` and `git switch track/lesson-06`. PR #6 is already open for it.
4. In `submissions/06/<username>.md` write the issue number and link.
5. Reference it in your commit: `git commit -m "Add lesson 06 submission (refs #1)"`.
6. Tick the `L06` boxes, push, then in PR #6 use `Closes #<n>` in the description, merge when green, and confirm the issue closed.