defmodule Opal.Repo.Migrations.CreateBills do
  use Ecto.Migration

  def change do
    create table(:bills) do
      add :name, :text, null: false
      add :amount, :decimal, null: false
      add :due_date, :date, null: false
      add :recurrence, :text, null: false, default: "once"
      add :category, :text
      add :status, :text, null: false, default: "active"
      add :paid_at, :naive_datetime
      add :next_due_date, :date

      timestamps()
    end

    create index(:bills, [:status])
    create index(:bills, [:due_date])
  end
end
