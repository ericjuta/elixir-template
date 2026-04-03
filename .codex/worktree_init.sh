#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "$0")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"

cd "$repo_root"
mix setup
if [ -d "$repo_root/symphony/elixir" ]; then
  (cd "$repo_root/symphony/elixir" && mix setup)
fi
