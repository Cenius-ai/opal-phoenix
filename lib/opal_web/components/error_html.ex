defmodule OpalWeb.ErrorHTML do
  use OpalWeb, :html

  def render("404.html", assigns) do
    ~H"""
    <div class="flex items-center justify-center min-h-screen bg-surface">
      <div class="text-center px-6">
        <h1 class="text-6xl font-display font-bold text-accent mb-4">404</h1>
        <p class="text-muted text-lg mb-6">Page not found</p>
        <a href="/" class="inline-flex items-center px-5 py-2.5 bg-accent text-white rounded-sm font-medium hover:opacity-90 transition-opacity no-underline">
          Back to Dashboard
        </a>
      </div>
    </div>
    """
  end

  def render("500.html", assigns) do
    ~H"""
    <div class="flex items-center justify-center min-h-screen bg-surface">
      <div class="text-center px-6">
        <h1 class="text-6xl font-display font-bold text-accent mb-4">500</h1>
        <p class="text-muted text-lg mb-6">Something went wrong</p>
        <a href="/" class="inline-flex items-center px-5 py-2.5 bg-accent text-white rounded-sm font-medium hover:opacity-90 transition-opacity no-underline">
          Back to Dashboard
        </a>
      </div>
    </div>
    """
  end
end
