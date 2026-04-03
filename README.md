# Brier

Minimal Phoenix 1.8 starter optimized for fast local feedback and AI-assisted development.

## Assumptions

- The app starts without Ecto so a fresh clone works without database setup.
- Tidewave is enabled only in the dev environment, matching its current Phoenix installation guidance.
- TimelessPhoenix is mounted behind Phoenix dev routes at /dev/dashboard so the starter stays safe by default.
- usage_rules keeps AGENTS.md and .agents/skills aligned with the exact project dependencies.

## Setup

~~~sh
mix deps.get
mix setup
~~~

## Run

~~~sh
iex -S mix phx.server
~~~

Visit http://localhost:4000.
Observability is available at http://localhost:4000/dev/dashboard.

## Checks

~~~sh
mix test
mix credo --strict
mix format --check-formatted
~~~

Or use the repo helpers:

~~~sh
make setup
make check
~~~

## Agent Workflow

- Start the Phoenix server in development when you want Tidewave runtime context available to an agent.
- Use the Timeless dashboard for logs, metrics, and traces while iterating locally.
- Run mix usage_rules.sync after dependency changes to refresh dependency-aware guidance.
- Keep AGENTS.md and generated skills committed so a fresh clone is immediately agent-ready.
