defmodule Brier.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {TimelessPhoenix, [data_dir: "priv/observability"]},
      BrierWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:brier, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Brier.PubSub},
      # Start a worker by calling: Brier.Worker.start_link(arg)
      # {Brier.Worker, arg},
      # Start to serve requests, typically the last entry
      BrierWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Brier.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    BrierWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
