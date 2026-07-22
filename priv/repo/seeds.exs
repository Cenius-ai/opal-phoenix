alias Opal.{Repo, Bill}

# Idempotent seeding — only insert if no bills exist
if Repo.aggregate(Bill, :count) == 0 do
  today = Date.utc_today()

  bills_data = [
    # Overdue bills
    %{
      name: "Rent — Willow Apartments",
      amount: Decimal.new("1850.00"),
      due_date: Date.add(today, -5),
      recurrence: "monthly",
      category: "housing",
      status: "overdue"
    },
    %{
      name: "Internet — Spectrum",
      amount: Decimal.new("79.99"),
      due_date: Date.add(today, -3),
      recurrence: "monthly",
      category: "utilities",
      status: "overdue"
    },
    %{
      name: "Electric Bill — ConEd",
      amount: Decimal.new("134.50"),
      due_date: Date.add(today, -1),
      recurrence: "monthly",
      category: "utilities",
      status: "overdue"
    },

    # Due this week
    %{
      name: "Car Insurance — Geico",
      amount: Decimal.new("156.00"),
      due_date: Date.add(today, 2),
      recurrence: "monthly",
      category: "insurance",
      status: "active"
    },
    %{
      name: "Phone Plan — T-Mobile",
      amount: Decimal.new("85.00"),
      due_date: Date.add(today, 3),
      recurrence: "monthly",
      category: "utilities",
      status: "active"
    },
    %{
      name: "Spotify Premium",
      amount: Decimal.new("11.99"),
      due_date: Date.add(today, 4),
      recurrence: "monthly",
      category: "entertainment",
      status: "active"
    },
    %{
      name: "Netflix Standard",
      amount: Decimal.new("15.49"),
      due_date: Date.add(today, 5),
      recurrence: "monthly",
      category: "entertainment",
      status: "active"
    },

    # Due later
    %{
      name: "Gym Membership — Crunch Fitness",
      amount: Decimal.new("29.99"),
      due_date: Date.add(today, 10),
      recurrence: "monthly",
      category: "healthcare",
      status: "active"
    },
    %{
      name: "Credit Card — Chase Sapphire",
      amount: Decimal.new("450.00"),
      due_date: Date.add(today, 14),
      recurrence: "monthly",
      category: "other",
      status: "active"
    },
    %{
      name: "Student Loan — Nelnet",
      amount: Decimal.new("325.75"),
      due_date: Date.add(today, 18),
      recurrence: "monthly",
      category: "education",
      status: "active"
    },
    %{
      name: "New York Times Digital",
      amount: Decimal.new("12.00"),
      due_date: Date.add(today, 22),
      recurrence: "monthly",
      category: "subscriptions",
      status: "active"
    },

    # Yearly bills
    %{
      name: "Amazon Prime Annual",
      amount: Decimal.new("139.00"),
      due_date: Date.add(today, 45),
      recurrence: "yearly",
      category: "subscriptions",
      status: "active"
    },
    %{
      name: "Domain Renewal — namecheap",
      amount: Decimal.new("18.98"),
      due_date: Date.add(today, 60),
      recurrence: "yearly",
      category: "subscriptions",
      status: "active"
    },

    # One-time bills
    %{
      name: "Dentist Appointment Copay",
      amount: Decimal.new("40.00"),
      due_date: Date.add(today, 8),
      recurrence: "once",
      category: "healthcare",
      status: "active"
    },

    # Paid bills
    %{
      name: "Water Bill — City Utilities",
      amount: Decimal.new("62.30"),
      due_date: Date.add(today, -12),
      recurrence: "monthly",
      category: "utilities",
      status: "paid",
      paid_at:
        NaiveDateTime.utc_now()
        |> NaiveDateTime.add(-12 * 86400, :second)
        |> NaiveDateTime.truncate(:second)
    },
    %{
      name: "Groceries — Weekly Budget",
      amount: Decimal.new("175.00"),
      due_date: Date.add(today, -7),
      recurrence: "weekly",
      category: "groceries",
      status: "paid",
      paid_at:
        NaiveDateTime.utc_now()
        |> NaiveDateTime.add(-7 * 86400, :second)
        |> NaiveDateTime.truncate(:second)
    },
    %{
      name: "Gas Bill — National Grid",
      amount: Decimal.new("95.40"),
      due_date: Date.add(today, -10),
      recurrence: "monthly",
      category: "utilities",
      status: "paid",
      paid_at:
        NaiveDateTime.utc_now()
        |> NaiveDateTime.add(-10 * 86400, :second)
        |> NaiveDateTime.truncate(:second)
    }
  ]

  Enum.each(bills_data, fn attrs ->
    %Bill{}
    |> Bill.changeset(attrs)
    |> Repo.insert!()
  end)

  IO.puts("Seeded #{length(bills_data)} demo bills.")
else
  IO.puts("Bills already exist — skipping seed.")
end
