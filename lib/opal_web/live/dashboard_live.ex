defmodule OpalWeb.DashboardLive do
  use OpalWeb, :live_view

  import OpalWeb.LiveHelpers

  alias Opal.Bills

  @impl true
  def mount(_params, _session, socket) do
    bills = Bills.list_active_bills()
    overdue_count = Bills.count_overdue()
    upcoming_count = Bills.count_upcoming(7)
    paid_count = Bills.count_paid_this_month()

    {:ok,
     assign(socket,
       bills: bills,
       overdue_count: overdue_count,
       upcoming_count: upcoming_count,
       paid_count: paid_count
     )}
  end

  @impl true
  def handle_event("pay", %{"id" => id}, socket) do
    bill = Bills.get_bill!(id)

    case Bills.mark_as_paid(bill) do
      {:ok, _paid_bill} ->
        bills = Bills.list_active_bills()
        overdue_count = Bills.count_overdue()
        upcoming_count = Bills.count_upcoming(7)
        paid_count = Bills.count_paid_this_month()

        {:noreply,
         socket
         |> assign(
           bills: bills,
           overdue_count: overdue_count,
           upcoming_count: upcoming_count,
           paid_count: paid_count
         )
         |> put_flash(:info, "\"#{bill.name}\" marked as paid")}

      {:error, _changeset} ->
        {:noreply, put_flash(socket, :error, "Could not mark bill as paid")}
    end
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    bill = Bills.get_bill!(id)

    case Bills.delete_bill(bill) do
      {:ok, _} ->
        bills = Bills.list_active_bills()
        overdue_count = Bills.count_overdue()
        upcoming_count = Bills.count_upcoming(7)
        paid_count = Bills.count_paid_this_month()

        {:noreply,
         socket
         |> assign(
           bills: bills,
           overdue_count: overdue_count,
           upcoming_count: upcoming_count,
           paid_count: paid_count
         )
         |> put_flash(:info, "\"#{bill.name}\" deleted")}

      {:error, _} ->
        {:noreply, put_flash(socket, :error, "Could not delete bill")}
    end
  end
end
