import Config

config :opal,
  ecto_repos: [Opal.Repo]

config :opal, Opal.Repo,
  database: "opal_dev.db",
  journal_mode: :wal,
  pool_size: 5

config :opal, OpalWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [
    formats: [html: OpalWeb.ErrorHTML],
    layout: false
  ],
  pubsub_server: Opal.PubSub,
  live_view: [signing_salt: "opal-live-salt"]

config :phoenix, :json_library, Jason

import_config "#{config_env()}.exs"
