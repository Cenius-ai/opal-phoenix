defmodule Opal.Repo do
  use Ecto.Repo, otp_app: :opal, adapter: Ecto.Adapters.SQLite3
end
