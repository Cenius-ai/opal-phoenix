defmodule OpalWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :opal

  @session_options [
    store: :cookie,
    key: "_opal_session",
    signing_salt: "opal-sign-salt",
    same_site: "Lax"
  ]

  socket "/live", Phoenix.LiveView.Socket,
    websocket: [connect_info: [session: @session_options]]

  plug Plug.Session, @session_options

  plug :fetch_session

  plug Plug.Static,
    at: "/",
    from: :opal,
    gzip: false,
    only: OpalWeb.static_paths()

  if code_reloading? do
    plug Phoenix.CodeReloader
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug OpalWeb.Router
end
