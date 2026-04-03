---
name: land
description: Land a PR by resolving conflicts, watching checks, and merging only when green.
---

# Land

## Goals

- Keep the branch mergeable with origin/main.
- Ensure local validation and PR checks are green.
- Merge only after review feedback is addressed.

## Workflow

1. Confirm you are on the PR branch with a clean working tree.
2. Run the full local gate before any merge attempt:
   - mix check
3. Identify the PR for the current branch:
   - gh pr view --json number,url,title,body,mergeable,mergeStateStatus
4. If the branch conflicts with origin/main:
   - run the pull skill
   - rerun mix check
   - push the updated branch
5. Read all open review feedback:
   - gh pr view --comments
   - gh api repos/{owner}/{repo}/pulls/<pr_number>/comments
6. Treat actionable review comments as blocking until fixed or explicitly pushed back on.
7. Wait for checks:
   - gh pr checks --watch
8. If checks fail, inspect the failing runs, fix the issue, revalidate locally, commit, and push.
9. Once checks are green and feedback is resolved, squash-merge:
   - gh pr merge --squash

## Guardrails

- Do not merge with unresolved review feedback.
- Do not enable auto-merge just to skip the wait.
- If mergeability is unknown, wait and re-check instead of guessing.
