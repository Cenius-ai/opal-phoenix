defmodule Opal.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Opal.Repo,
      {Phoenix.PubSub, name: Opal.PubSub},
      OpalWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: Opal.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    OpalWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
