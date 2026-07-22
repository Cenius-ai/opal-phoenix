import Config

config :opal, Opal.Repo,
  database: Path.expand("../opal_dev.db", __DIR__)

config :opal, OpalWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: String.to_integer(System.get_env("PORT", "4000"))],
  debug_errors: false,
  check_origin: false,
  code_reloader: true,
  secret_key_base: System.get_env("SECRET_KEY_BASE") || Base.encode16(:crypto.strong_rand_bytes(32)),
  watchers: []

config :phoenix_live_reload, :interval, 2000
