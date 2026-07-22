defmodule OpalWeb.BillLive.Show do
  use OpalWeb, :live_view

  import OpalWeb.LiveHelpers

  alias Opal.Bills

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    bill = Bills.get_bill!(id)
    {:ok, assign(socket, bill: bill, page_title: bill.name)}
  end

  @impl true
  def handle_event("pay", _params, socket) do
    bill = socket.assigns.bill

    case Bills.mark_as_paid(bill) do
      {:ok, paid_bill} ->
        {:noreply,
         socket
         |> assign(bill: paid_bill)
         |> put_flash(:info, "\"#{bill.name}\" marked as paid")}

      {:error, _changeset} ->
        {:noreply, put_flash(socket, :error, "Could not mark bill as paid")}
    end
  end

  @impl true
  def handle_event("delete", _params, socket) do
    bill = socket.assigns.bill

    case Bills.delete_bill(bill) do
      {:ok, _} ->
        {:noreply,
         socket
         |> put_flash(:info, "\"#{bill.name}\" deleted")
         |> push_navigate(to: "/")}

      {:error, _} ->
        {:noreply, put_flash(socket, :error, "Could not delete bill")}
    end
  end
end
