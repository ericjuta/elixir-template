---
name: push
description: Push the current branch to origin and create or update the corresponding pull request.
---

# Push

## Prerequisites

- gh is installed and authenticated for this repository.

## Workflow

1. Identify the current branch and inspect git status.
2. Run local validation before pushing:
   - use mix check for root Phoenix app changes
   - use make symphony-check for changes under symphony/
   - run both when the branch changes both surfaces
3. Push to origin with upstream tracking if needed:
   - git push -u origin HEAD
4. If push is rejected because the branch is stale or non-fast-forward:
   - run the pull skill
   - rerun validation
   - push again
5. If push fails because of auth, permissions, or remote policy, stop and surface the exact error.
6. Ensure a PR exists for the branch:
   - create one if missing
   - update title and body if it already exists
7. Use .github/pull_request_template.md as the PR body shape.
8. Reply with the final PR URL.

## Notes

- Prefer normal pushes. Use --force-with-lease only after an intentional history rewrite.
- Re-evaluate the PR title whenever scope changes.
