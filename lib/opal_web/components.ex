defmodule OpalWeb.Components do
  use Phoenix.Component

  attr :class, :string, default: nil
  attr :rest, :global

  slot :inner_block, required: true

  def badge(assigns) do
    ~H"""
    <span class={["inline-flex items-center px-2 py-0.5 rounded-sm text-xs font-semibold font-mono tracking-wide", @class]} {@rest}>
      <%= render_slot(@inner_block) %>
    </span>
    """
  end

  attr :href, :string, required: true
  attr :class, :string, default: nil
  attr :rest, :global

  slot :inner_block, required: true

  def link_button(assigns) do
    ~H"""
    <a href={@href} class={["inline-flex items-center gap-2 px-4 py-2.5 rounded-sm font-medium text-sm transition-colors no-underline", @class]} {@rest}>
      <%= render_slot(@inner_block) %>
    </a>
    """
  end

  attr :class, :string, default: nil
  attr :type, :string, default: "button"
  attr :rest, :global

  slot :inner_block, required: true

  def button(assigns) do
    ~H"""
    <button type={@type} class={["inline-flex items-center gap-2 px-4 py-2.5 rounded-sm font-medium text-sm transition-colors cursor-pointer", @class]} {@rest}>
      <%= render_slot(@inner_block) %>
    </button>
    """
  end

  attr :label, :string, required: true
  attr :value, :string, default: nil
  attr :class, :string, default: nil

  def stat_card(assigns) do
    ~H"""
    <div class={["bg-card border border-hairline rounded-sm p-4", @class]}>
      <dt class="text-xs font-medium text-muted uppercase tracking-wider mb-1"><%= @label %></dt>
      <dd class="text-2xl font-display font-bold text-fg"><%= @value %></dd>
    </div>
    """
  end
end
