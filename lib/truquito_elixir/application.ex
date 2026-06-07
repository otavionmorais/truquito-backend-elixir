defmodule TruquitoElixir.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      TruquitoElixirWeb.Telemetry,
      {Phoenix.PubSub, name: TruquitoElixir.PubSub},
      {Registry, keys: :unique, name: Truquito.RoomRegistry},
      {DynamicSupervisor, name: Truquito.RoomSupervisor, strategy: :one_for_one},
      TruquitoElixirWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: TruquitoElixir.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    TruquitoElixirWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
