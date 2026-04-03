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
7. Run mix check before every push. If you change docs-only files, still run at least the smallest relevant validation and record it.
8. If the change affects runtime behavior, validate the changed flow and record exact evidence in the workpad.
9. Use one persistent ## Codex Workpad comment on the Linear issue for plan, progress, acceptance criteria, and validation.
10. If a PR exists, treat review comments as blocking until addressed or explicitly pushed back on.
11. Do not invent Phoenix or library APIs. Search docs first when using unfamiliar libraries or macros.
12. Final message should report completed work and blockers only.

Recommended flow:

- Todo -> move to In Progress, create or update the workpad, plan, reproduce, implement, validate, push, open or update PR, move to Human Review.
- Rework -> reopen planning, address feedback, revalidate, push, return to Human Review.
- Merging -> use the .codex/skills/land workflow to land the PR safely.
