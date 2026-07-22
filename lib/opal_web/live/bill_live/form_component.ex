defmodule OpalWeb.BillLive.FormComponent do
  use OpalWeb, :live_component

  alias Opal.Bill

  attr :changeset, :any, required: true
  attr :field, :atom, required: true

  def error_tag(assigns) do
    changeset = assigns.changeset
    field = assigns.field

    msg =
      if changeset.action do
        case changeset.errors[field] do
          {msg, _} -> msg
          nil -> nil
        end
      end

    assigns = assign(assigns, :msg, msg)

    ~H"""
    <%= if @msg do %>
      <p class="text-xs text-red-400 mt-1"><%= @msg %></p>
    <% end %>
    """
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="bg-card border border-hairline rounded-sm p-6">
      <.form for={@changeset} phx-target={@myself} phx-change="validate" phx-submit="save" class="flex flex-col gap-5">
        <div>
          <label for="bill_name" class="block text-sm font-medium text-fg mb-1.5">Name</label>
          <input
            type="text"
            id="bill_name"
            name="bill[name]"
            value={get_field_value(@changeset, :name)}
            class={"w-full px-3 py-3 bg-surface border rounded-sm text-sm text-fg placeholder:text-muted/50 focus:outline-none focus:ring-2 focus:ring-accent/40 focus:border-accent min-h-[44px] #{error_class(@changeset, :name)}"}
            placeholder="e.g. Rent, Netflix, Internet"
            required
          />
          <.error_tag changeset={@changeset} field={:name} />
        </div>

        <div>
          <label for="bill_amount" class="block text-sm font-medium text-fg mb-1.5">Amount ($)</label>
          <input
            type="number"
            id="bill_amount"
            name="bill[amount]"
            value={get_field_value(@changeset, :amount)}
            step="0.01"
            min="0.01"
            class={"w-full px-3 py-3 bg-surface border rounded-sm text-sm text-fg placeholder:text-muted/50 focus:outline-none focus:ring-2 focus:ring-accent/40 focus:border-accent min-h-[44px] #{error_class(@changeset, :amount)}"}
            placeholder="0.00"
            required
          />
          <.error_tag changeset={@changeset} field={:amount} />
        </div>

        <div>
          <label for="bill_due_date" class="block text-sm font-medium text-fg mb-1.5">Due Date</label>
          <input
            type="date"
            id="bill_due_date"
            name="bill[due_date]"
            value={get_field_value(@changeset, :due_date)}
            class={"w-full px-3 py-3 bg-surface border rounded-sm text-sm text-fg focus:outline-none focus:ring-2 focus:ring-accent/40 focus:border-accent min-h-[44px] #{error_class(@changeset, :due_date)}"}
            required
          />
          <.error_tag changeset={@changeset} field={:due_date} />
        </div>

        <div>
          <label for="bill_recurrence" class="block text-sm font-medium text-fg mb-1.5">Recurrence</label>
          <select
            id="bill_recurrence"
            name="bill[recurrence]"
            class={"w-full px-3 py-3 bg-surface border rounded-sm text-sm text-fg focus:outline-none focus:ring-2 focus:ring-accent/40 focus:border-accent min-h-[44px] #{error_class(@changeset, :recurrence)}"}
          >
            <option value="once" selected>One-time</option>
            <option value="weekly">Weekly</option>
            <option value="monthly">Monthly</option>
            <option value="yearly">Yearly</option>
          </select>
          <.error_tag changeset={@changeset} field={:recurrence} />
        </div>

        <div>
          <label for="bill_category" class="block text-sm font-medium text-fg mb-1.5">Category</label>
          <select
            id="bill_category"
            name="bill[category]"
            class={"w-full px-3 py-3 bg-surface border rounded-sm text-sm text-fg focus:outline-none focus:ring-2 focus:ring-accent/40 focus:border-accent min-h-[44px] #{error_class(@changeset, :category)}"}
          >
            <option value="">-- Select a category --</option>
            <%= for cat <- Bill.category_values() do %>
              <option value={cat}><%= String.capitalize(cat) %></option>
            <% end %>
          </select>
          <.error_tag changeset={@changeset} field={:category} />
        </div>

        <div class="flex flex-col sm:flex-row items-stretch sm:items-center gap-3 pt-2">
          <button type="submit" class="inline-flex items-center justify-center gap-2 px-5 py-3 bg-accent text-white rounded-sm text-sm font-medium hover:opacity-90 transition-opacity cursor-pointer min-h-[44px]">
            <%= if @action == :edit, do: "Save Changes", else: "Create Bill" %>
          </button>
          <a href="/" class="inline-flex items-center justify-center px-4 py-3 text-sm text-muted hover:text-fg transition-colors no-underline min-h-[44px]">Cancel</a>
        </div>
      </.form>
    </div>
    """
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
    save_bill(socket, socket.assigns.action, params)
  end

  defp save_bill(socket, :new, params) do
    case Opal.Bills.create_bill(params) do
      {:ok, _bill} ->
        {:noreply,
         socket
         |> put_flash(:info, "Bill created successfully")
         |> push_navigate(to: "/")}

      {:error, changeset} ->
        {:noreply, assign(socket, changeset: changeset)}
    end
  end

  defp save_bill(socket, :edit, params) do
    case Opal.Bills.update_bill(socket.assigns.bill, params) do
      {:ok, _bill} ->
        {:noreply,
         socket
         |> put_flash(:info, "Bill updated successfully")
         |> push_navigate(to: "/")}

      {:error, changeset} ->
        {:noreply, assign(socket, changeset: changeset)}
    end
  end

  defp get_field_value(changeset, field) do
    case Ecto.Changeset.get_field(changeset, field) do
      nil -> ""
      %Date{} = d -> Date.to_iso8601(d)
      val -> val
    end
  end

  defp error_class(changeset, field) do
    if changeset.action && changeset.errors[field], do: "border-red-400", else: "border-hairline"
  end
end
