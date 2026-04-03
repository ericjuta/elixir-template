# Symphony Setup

This repository includes the repo-facing files needed for Symphony to orchestrate Codex against brier. Symphony itself still runs as a separate service.

## Files in this repo

- `WORKFLOW.md`: Symphony workflow contract for this repository
- `.codex/worktree_init.sh`: workspace bootstrap helper
- `.codex/skills/`: repo-local skills used by Symphony workers
- `.github/pull_request_template.md`: PR body template used by push flows

## Before first run

Update `WORKFLOW.md`:

- set `tracker.project_slug` to your Linear project slug
- confirm the issue states in your Linear workflow match:
  - `Todo`
  - `In Progress`
  - `Human Review`
  - `Merging`
  - `Rework`
  - `Done`
- adjust `workspace.root` if needed
- adjust `hooks.after_create` if the clone URL or bootstrap steps change

Required environment at Symphony launch time:

- `LINEAR_API_KEY` available in the process environment
- authenticated `codex`
- authenticated `gh`
- a clone URL in `hooks.after_create` that works non-interactively

## Run Symphony

From a separate Symphony checkout:

~~~sh
cd /path/to/symphony/elixir
mise trust
mise install
mise exec -- mix setup
mise exec -- mix build
mise exec -- ./bin/symphony /Users/ericjuta/Projects/brier/WORKFLOW.md \
  --i-understand-that-this-will-be-running-without-the-usual-guardrails
~~~

Optional dashboard:

~~~sh
mise exec -- ./bin/symphony /Users/ericjuta/Projects/brier/WORKFLOW.md \
  --i-understand-that-this-will-be-running-without-the-usual-guardrails \
  --port 4040
~~~

## What workers do in this repo

- bootstrap a workspace clone with `mix setup`
- use `mix check` as the default code-change gate
- use the `launch-app` skill for runtime validation when app behavior changes
- use Tidewave and Timeless context from the running Phoenix app when needed

## First-run checklist

- confirm no unexpected active Linear tickets are in `Todo`, `In Progress`, or `Rework`
- start Symphony
- move one small ticket to `Todo`
- verify a worker claims it and writes a `## Codex Workpad` comment
- verify the worker branch and PR appear on GitHub
