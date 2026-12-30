#!/usr/bin/env bash
# Usage: check-lesson.sh <head-branch> <base-ref>
# Gate: lesson N may only pass if lessons 1..N-1 are already merged into <base-ref> (main).
set -euo pipefail
branch="${1:?head branch name required}"
base="${2:-origin/main}"

if [[ ! "$branch" =~ ^(track/)?lesson-([0-9]{2})(-|$) ]]; then
  echo "::error::Branch '$branch' must be named track/lesson-NN (for example track/lesson-02)."
  exit 1
fi
n=$((10#${BASH_REMATCH[2]}))
nn=$(printf '%02d' "$n")
fail=0

# 1. Previous lessons must already exist on the base branch.
for ((i = 1; i < n; i++)); do
  p=$(printf '%02d' "$i")
  if ! git ls-tree -r --name-only "$base" | grep -Eq "^submissions/$p/.+\.md$"; then
    echo "::error::Lesson $p is not merged into $base yet. Finish and merge it before lesson $nn."
    fail=1
  fi
done

# 2. This lesson needs a submission file.
if ! ls submissions/"$nn"/*.md >/dev/null 2>&1; then
  echo "::error::Missing submissions/$nn/<your-username>.md"
  fail=1
fi

# 3. All checklist boxes for this lesson must be ticked.
total=$(grep -Ec "^- \[[ xX]\] L$nn\." CHECKLIST.md || true)
open=$(grep -Ec "^- \[ \] L$nn\." CHECKLIST.md || true)
if [[ "$total" -eq 0 || "$open" -ne 0 ]]; then
  echo "::error::CHECKLIST.md: tick every L$nn item ($open unticked of $total)."
  fail=1
fi

# 4. Optional lesson-specific check.
if [[ -x "scripts/checks/$nn.sh" ]]; then
  "scripts/checks/$nn.sh" || fail=1
fi

[[ "$fail" -eq 0 ]] && echo "Lesson $nn gate passed."
exit "$fail"