defmodule OpalWeb do
  def static_paths, do: ~w(css js fonts favicon.ico robots.txt)

  def live_view do
    quote do
      use Phoenix.LiveView,
        layout: {OpalWeb.Layouts, :app}

      unquote(html_helpers())
    end
  end

  def live_component do
    quote do
      use Phoenix.LiveComponent

      unquote(html_helpers())
    end
  end

  def html do
    quote do
      use Phoenix.Component

      import Phoenix.HTML
      unquote(html_helpers())
    end
  end

  def router do
    quote do
      use Phoenix.Router
      import Phoenix.LiveView.Router
    end
  end

  defmacro __using__(which) when is_atom(which) do
    apply(__MODULE__, which, [])
  end

  defp html_helpers do
    quote do
      alias Phoenix.LiveView.JS
      import OpalWeb.Components
      import OpalWeb.LiveHelpers
    end
  end
end
