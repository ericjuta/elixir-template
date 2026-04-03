---
name: commit
description: Create a well-formed git commit from the current working tree.
---

# Commit

## Goals

- Produce a commit that matches the actual staged changes.
- Use a clear conventional-style subject.
- Include rationale and validation in the body.

## Steps

1. Read the session context and inspect the working tree with git status, git diff, and git diff --staged.
2. Stage the intended files only. Include new files when they belong to the change.
3. Sanity-check newly added files before committing. Flag accidental artifacts, logs, or generated junk.
4. Choose a concise subject that matches the change. Prefer forms like feat(scope): ..., fix(scope): ..., docs(scope): ..., chore(scope): ....
5. Write a wrapped commit body with:
   - Summary: what changed
   - Rationale: why it changed
   - Validation: commands run, or not run with reason
6. Create the commit with git commit -F using a file or here-doc so newlines are preserved.
7. End the message with exactly one trailer:
   Co-authored-by: Codex <noreply@openai.com>

## Validation

Use the smallest meaningful proof for the change.

- Prefer mix check for root Phoenix app changes.
- Prefer make symphony-check for changes under symphony/.
- Run both when the change spans both surfaces.
