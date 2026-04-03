---
name: launch-app
description: Launch the Phoenix app for runtime validation and confirm the local endpoints are healthy.
---

# Launch App

Use this skill when a change touches runtime behavior, routing, templates, components, or anything that should be exercised in a running Phoenix app.

## Start

From the repository root:

~~~sh
mix setup
iex -S mix phx.server
~~~

If dependencies are already fetched and assets are current, `mix phx.server` is sufficient.

## Verify health

Confirm the main app is serving:

~~~sh
curl -I http://localhost:4000
~~~

Expected result:

- HTTP 200 for the home page
- the server log shows Phoenix/Bandit startup without boot errors

Confirm observability is available:

~~~sh
curl -I http://localhost:4000/dev/dashboard
~~~

Expected result:

- HTTP 200 for the Timeless dashboard in development

## Runtime context

- Tidewave is mounted in development while the Phoenix server is running.
- Timeless observability is available at `http://localhost:4000/dev/dashboard`.
- Local observability data is written under `priv/observability/`.

## Notes

- Record the exact launch command and health-check evidence in the workpad when runtime validation is part of acceptance.
- If the changed flow is user-facing, exercise the specific route or page that was modified, not just the root path.
