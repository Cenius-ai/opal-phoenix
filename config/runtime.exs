import Config

if config_env() == :prod do
  database_path =
    System.get_env("DATABASE_PATH", "opal_prod.db")

  config :opal, Opal.Repo,
    database: database_path,
    pool_size: String.to_integer(System.get_env("POOL_SIZE", "10"))

  secret_key_base =
    System.get_env("SECRET_KEY_BASE") ||
      raise "SECRET_KEY_BASE must be set in production"

  config :opal, OpalWeb.Endpoint,
    http: [ip: {0, 0, 0, 0}, port: String.to_integer(System.get_env("PORT", "4000"))],
    secret_key_base: secret_key_base,
    check_origin: false
end
