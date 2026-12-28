# Lesson 04: Merge conflicts

**Goal:** resolve a conflict without panic.

## Concepts
- A conflict happens when two branches change the same lines.
- Git marks conflicts with `<<<<<<<`, `=======`, `>>>>>>>`. You edit the file, `git add` it, then commit.

## Do it
1. `git switch main && git pull`, then `git switch -c lesson-04-conflicts`.
2. Create `conflict.txt` with a line `color: blue` and commit.
3. Create `side` branch, change the line to `color: green`, commit.
4. Back on `lesson-04-conflicts`, change it to `color: red`, commit, then `git merge side`.
5. Open `conflict.txt`, pick or combine the value, remove the markers, `git add conflict.txt`, `git commit`.
6. In `submissions/04/<username>.md` describe what the markers meant and how you chose the result.
7. Tick the `L04` boxes, push, open a PR, merge when green.