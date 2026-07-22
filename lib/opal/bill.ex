defmodule Opal.Bill do
  use Ecto.Schema
  import Ecto.Changeset

  @recurrence_values ~w(once weekly monthly yearly)
  @category_values ~w(housing utilities groceries transport insurance entertainment healthcare education subscriptions other)

  schema "bills" do
    field :name, :string
    field :amount, :decimal
    field :due_date, :date
    field :recurrence, :string, default: "once"
    field :category, :string
    field :status, :string, default: "active"
    field :paid_at, :naive_datetime
    field :next_due_date, :date

    timestamps()
  end

  def changeset(bill, attrs) do
    bill
    |> cast(attrs, [:name, :amount, :due_date, :recurrence, :category, :status, :paid_at, :next_due_date])
    |> validate_required([:name, :amount, :due_date, :recurrence])
    |> validate_inclusion(:recurrence, @recurrence_values)
    |> validate_inclusion(:category, @category_values)
    |> validate_inclusion(:status, ~w(active paid overdue))
    |> validate_number(:amount, greater_than: 0)
    |> validate_length(:name, min: 1, max: 200)
    |> update_status()
  end

  defp update_status(changeset) do
    due_date = get_field(changeset, :due_date)
    status = get_field(changeset, :status)

    cond do
      status == "paid" ->
        changeset
      due_date && Date.compare(due_date, Date.utc_today()) == :lt && status != "paid" ->
        put_change(changeset, :status, "overdue")
      true ->
        put_change(changeset, :status, "active")
    end
  end

  def recurrence_values, do: @recurrence_values
  def category_values, do: @category_values
end
