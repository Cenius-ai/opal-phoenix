import Config

config :opal, Opal.Repo,
  database: Path.expand("../opal_test.db", __DIR__),
  pool: Ecto.Adapters.SQL.Sandbox

config :opal, OpalWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: System.get_env("SECRET_KEY_BASE") || Base.encode16(:crypto.strong_rand_bytes(32)),
  server: false
