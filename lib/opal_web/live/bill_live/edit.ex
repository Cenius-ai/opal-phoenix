defmodule OpalWeb.BillLive.Edit do
  use OpalWeb, :live_view

  alias Opal.Bills
  alias Opal.Bill

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    bill = Bills.get_bill!(id)
    changeset = Bill.changeset(bill, %{})

    {:ok,
     assign(socket,
       bill: bill,
       changeset: changeset,
       page_title: "Edit Bill"
     )}
  end
end
