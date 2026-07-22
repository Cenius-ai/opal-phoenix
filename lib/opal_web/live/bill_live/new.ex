defmodule OpalWeb.BillLive.New do
  use OpalWeb, :live_view

  alias Opal.Bills
  alias Opal.Bill

  @impl true
  def mount(_params, _session, socket) do
    changeset = Bill.changeset(%Bill{}, %{})

    {:ok,
     assign(socket,
       changeset: changeset,
       page_title: "Add Bill"
     )}
  end

  @impl true
  def handle_event("validate", %{"bill" => params}, socket) do
    changeset =
      %Bill{}
      |> Bill.changeset(params)
      |> Map.put(:action, :validate)

    {:noreply, assign(socket, changeset: changeset)}
  end

  @impl true
  def handle_event("save", %{"bill" => params}, socket) do
    case Bills.create_bill(params) do
      {:ok, _bill} ->
        {:noreply,
         socket
         |> put_flash(:info, "Bill created successfully")
         |> push_navigate(to: "/")}

      {:error, changeset} ->
        {:noreply, assign(socket, changeset: changeset)}
    end
  end
end
