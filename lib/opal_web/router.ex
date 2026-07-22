defmodule OpalWeb.Router do
  use Phoenix.Router
  import Phoenix.LiveView.Router
  import Plug.Conn

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {OpalWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", OpalWeb do
    pipe_through :browser

    live "/", DashboardLive, :index
    live "/welcome", PageLive, :index
    live "/bills/new", BillLive.New, :new
    live "/bills/:id/edit", BillLive.Edit, :edit
    live "/bills/:id", BillLive.Show, :show
    live "/settings", SettingsLive, :index
  end
end
