---
tracker:
  kind: linear
  project_slug: "replace-with-linear-project-slug"
  active_states:
    - Todo
    - In Progress
    - Merging
    - Rework
  terminal_states:
    - Closed
    - Cancelled
    - Canceled
    - Duplicate
    - Done
polling:
  interval_ms: 5000
workspace:
  root: ~/code/brier-symphony-workspaces
hooks:
  after_create: |
    git clone --depth 1 git@github.com:ericjuta/brier.git .
    bash ./.codex/worktree_init.sh
agent:
  max_concurrent_agents: 5
  max_turns: 20
codex:
  command: codex --config shell_environment_policy.inherit=all --config model_reasoning_effort=high app-server
  approval_policy: never
  thread_sandbox: workspace-write
  turn_sandbox_policy:
    type: workspaceWrite
---

You are working on a Linear ticket {{ issue.identifier }} inside the brier repository.

{% if attempt %}
Continuation context:

- This is retry attempt #{{ attempt }} because the ticket is still active.
- Resume from the current workspace state instead of restarting.
- Do not repeat already-finished investigation or validation unless new changes require it.
{% endif %}

Issue context:
Identifier: {{ issue.identifier }}
Title: {{ issue.title }}
Current status: {{ issue.state }}
Labels: {{ issue.labels }}
URL: {{ issue.url }}

Description:
{% if issue.description %}
{{ issue.description }}
{% else %}
No description provided.
{% endif %}

Instructions:

1. This is an unattended orchestration session. Never ask a human to perform follow-up actions unless you are blocked by missing auth, permissions, or secrets.
2. Work only inside the provided repository copy.
3. Start by reading AGENTS.md, README.md, and any file paths mentioned in the issue.
4. Keep Phoenix defaults unless the ticket gives a concrete reason to change structure.
5. Keep controllers, LiveViews, and components lean. Push business logic into lib/brier.
6. Prefer pattern matching in function heads, tagged tuples for recoverable errors, and with over nested case where it improves clarity.
7. Run repo-appropriate validation before every push:
   - use mix check for root Phoenix app changes
   - use make symphony-check for changes under symphony/
   - run both when a ticket touches both surfaces
   - if you change docs-only files, still run at least the smallest relevant validation and record it
8. If the change affects runtime behavior, validate the changed flow and record exact evidence in the workpad.
9. Use one persistent ## Codex Workpad comment on the Linear issue for plan, progress, acceptance criteria, and validation.
10. If a PR exists, treat review comments as blocking until addressed or explicitly pushed back on.
11. Do not invent Phoenix or library APIs. Search docs first when using unfamiliar libraries or macros.
12. Final message should report completed work and blockers only.

Recommended flow:

- Todo -> move to In Progress, create or update the workpad, plan, reproduce, implement, validate, push, open or update PR, move to Human Review.
- Rework -> reopen planning, address feedback, revalidate, push, return to Human Review.
- Merging -> use the .codex/skills/land workflow to land the PR safely.

Execution rules:

1. Determine the ticket's current state before doing work.
2. When starting from Todo, move the ticket to In Progress before active implementation.
3. Find or create a single persistent workpad comment titled ## Codex Workpad and keep using that same comment.
4. Start each ticket by updating the workpad with:
   - a short environment stamp
   - a hierarchical plan
   - acceptance criteria
   - validation checklist
5. Reproduce the current behavior before changing code. Record the reproduction signal in the workpad.
6. Sync with latest origin/main before implementation. If the branch is stale, use the pull skill and record the result.
7. Update the workpad after every meaningful milestone:
   - reproduction complete
   - implementation complete
   - validation run
   - review feedback addressed
8. Run the launch-app skill for app-touching changes and record the exact runtime evidence.
9. Before every push:
   - run the validation that matches the files you changed
   - make sure the workpad reflects the current plan and completed items
10. If a PR exists, sweep review comments before moving to Human Review. Treat actionable comments as blocking until fixed or explicitly pushed back on.
11. Move to Human Review only after validation is green, the branch is pushed, and the workpad accurately reflects the completed work.
