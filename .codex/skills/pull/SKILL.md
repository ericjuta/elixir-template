---
name: pull
description: Merge the latest origin/main into the current branch and resolve conflicts safely.
---

# Pull

## Workflow

1. Verify the working tree is clean or commit current work first.
2. Enable rerere locally if it is not already enabled:
   - git config rerere.enabled true
   - git config rerere.autoupdate true
3. Fetch origin.
4. Fast-forward the current branch from origin if needed:
   - git pull --ff-only origin $(git branch --show-current)
5. Merge origin/main into the current branch:
   - git -c merge.conflictstyle=zdiff3 merge origin/main
6. If conflicts appear, resolve them intentionally, stage the resolutions, and complete the merge.
7. Run the relevant validation, usually mix check for code changes.
8. Summarize the merge result, especially any meaningful conflict decisions.

## Conflict guidance

- Understand both sides before editing.
- Preserve behavior deliberately; do not delete code just to clear markers.
- For generated files, resolve source conflicts first and regenerate later if needed.
- Finish by running git diff --check to confirm no conflict markers remain.
