.PHONY: setup check symphony-setup symphony-build symphony-check

setup:
	mix setup

check:
	mix check

symphony-setup:
	cd symphony/elixir && mix setup

symphony-build:
	cd symphony/elixir && mix build

symphony-check:
	cd symphony/elixir && mix format --check-formatted
	cd symphony/elixir && mix specs.check
	cd symphony/elixir && mix test
