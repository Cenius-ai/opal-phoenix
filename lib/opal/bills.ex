defmodule Opal.Bills do
  import Ecto.Query, warn: false
  alias Opal.Repo
  alias Opal.Bill

  def list_bills do
    Bill
    |> order_by([b], asc: b.due_date)
    |> Repo.all()
  end

  def list_active_bills do
    Bill
    |> where([b], b.status != "paid")
    |> order_by([b], asc: b.due_date)
    |> Repo.all()
  end

  def list_upcoming_bills(days \\ 7) do
    today = Date.utc_today()
    future = Date.add(today, days)

    Bill
    |> where([b], b.status in ~w(active overdue) and b.due_date <= ^future)
    |> order_by([b], asc: b.due_date)
    |> Repo.all()
  end

  def get_bill!(id), do: Repo.get!(Bill, id)

  def get_bill(id), do: Repo.get(Bill, id)

  def create_bill(attrs \\ %{}) do
    %Bill{}
    |> Bill.changeset(attrs)
    |> Repo.insert()
  end

  def update_bill(%Bill{} = bill, attrs) do
    bill
    |> Bill.changeset(attrs)
    |> Repo.update()
  end

  def delete_bill(%Bill{} = bill) do
    Repo.delete(bill)
  end

  def mark_as_paid(%Bill{} = bill) do
    now = NaiveDateTime.truncate(NaiveDateTime.utc_now(), :second)

    Repo.transaction(fn ->
      {:ok, paid_bill} =
        bill
        |> Bill.changeset(%{status: "paid", paid_at: now})
        |> Repo.update()

      case bill.recurrence do
        rec when rec in ~w(weekly monthly yearly) ->
          next_date = compute_next_due_date(bill.due_date, bill.recurrence)
          create_bill(%{
            name: bill.name,
            amount: bill.amount,
            due_date: next_date,
            recurrence: bill.recurrence,
            category: bill.category,
            status: "active"
          })

        "once" ->
          :ok
      end

      paid_bill
    end)
  end

  def count_overdue do
    today = Date.utc_today()

    Bill
    |> where([b], b.status == "overdue" or (b.status == "active" and b.due_date < ^today))
    |> Repo.aggregate(:count)
  end

  def count_upcoming(days \\ 7) do
    today = Date.utc_today()
    future = Date.add(today, days)

    Bill
    |> where(
      [b],
      b.status in ~w(active overdue) and
        b.due_date >= ^today and
        b.due_date <= ^future
    )
    |> Repo.aggregate(:count)
  end

  def count_paid_this_month do
    today = Date.utc_today()
    start_of_month = Date.beginning_of_month(today)

    Bill
    |> where([b], b.status == "paid")
    |> where([b], b.paid_at >= ^NaiveDateTime.new!(start_of_month, ~T[00:00:00]))
    |> Repo.aggregate(:count)
  end

  defp compute_next_due_date(current_date, recurrence) do
    case recurrence do
      "weekly" -> Date.add(current_date, 7)
      "monthly" -> Date.add(current_date, 31)
      "yearly" -> Date.add(current_date, 365)
    end
    |> case do
      next_date -> next_date
    end
  end
end
