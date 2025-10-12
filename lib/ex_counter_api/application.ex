defmodule ExCounterApi.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # Start the Telemetry supervisor
      CounterApiWeb.Telemetry,
      # Start the PubSub system
      {Phoenix.PubSub, name: ExCounterApi.PubSub},
      # Start the Counter Supervisor
      {CounterApi.CounterSupervisor, []},
      # Start the Endpoint (http/https)
      CounterApiWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: ExCounterApi.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    CounterApiWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
