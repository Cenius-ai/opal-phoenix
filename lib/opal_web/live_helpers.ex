defmodule OpalWeb.LiveHelpers do
  import Phoenix.Component

  def status_badge(assigns) do
    assigns =
      assigns
      |> assign_new(:class, fn -> "" end)

    ~H"""
    <span class={[
      "inline-flex items-center px-2 py-0.5 rounded-sm text-xs font-semibold",
      status_badge_class(@status),
      @class
    ]}>
      <%= status_label(@status) %>
    </span>
    """
  end

  def status_dot_class("paid"), do: "bg-emerald-400"
  def status_dot_class("overdue"), do: "bg-red-400"
  def status_dot_class("active"), do: "bg-accent-light"

  defp status_badge_class("paid"), do: "bg-emerald-500/15 text-emerald-400"
  defp status_badge_class("overdue"), do: "bg-red-500/15 text-red-400"
  defp status_badge_class("active"), do: "bg-accent/15 text-accent-light"

  defp status_label("paid"), do: "Paid"
  defp status_label("overdue"), do: "Overdue"
  defp status_label("active"), do: "Active"

  def recurrence_label("once"), do: "One-time"
  def recurrence_label("weekly"), do: "Weekly"
  def recurrence_label("monthly"), do: "Monthly"
  def recurrence_label("yearly"), do: "Yearly"
  def recurrence_label(_), do: "Unknown"

  def format_date(date) when is_binary(date) do
    case Date.from_iso8601(date) do
      {:ok, d} -> format_date(d)
      _ -> date
    end
  end

  def format_date(%Date{} = date) do
    Calendar.strftime(date, "%b %-d, %Y")
  end

  def format_currency(%Decimal{} = amount) do
    "$#{Decimal.round(amount, 2) |> Decimal.to_string(:normal)}"
  end

  def format_currency(amount) when is_number(amount) do
    "$#{:erlang.float_to_binary(amount, decimals: 2)}"
  end

  def format_currency(amount) when is_binary(amount) do
    case Decimal.parse(amount) do
      {:ok, d} -> format_currency(d)
      _ -> "$0.00"
    end
  end

  def relative_date(%Date{} = date) do
    days = Date.diff(date, Date.utc_today())

    cond do
      days == 0 -> "Today"
      days == 1 -> "Tomorrow"
      days == -1 -> "Yesterday"
      days > 0 && days <= 7 -> "in #{days} days"
      days < 0 && days >= -7 -> "#{abs(days)} days ago"
      true -> format_date(date)
    end
  end
end
