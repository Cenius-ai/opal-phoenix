defmodule OpalWeb.SettingsLive do
  use OpalWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       theme: "light",
       page_title: "Settings"
     )}
  end

  @impl true
  def handle_event("toggle_theme", %{"theme" => theme}, socket) do
    {:noreply,
     socket
     |> assign(theme: theme)
     |> push_event("update-theme", %{theme: theme})
     |> put_flash(:info, "Theme changed to #{String.capitalize(theme)}")}
  end
end
