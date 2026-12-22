defmodule HologramSkeleton.PricingPage do
  use Hologram.Page

  alias Hologram.UI.Link
  alias HologramSkeleton.AnalyticsLayout
  alias HologramSkeleton.CheckoutPage

  route "/pricing"

  layout AnalyticsLayout

  def template do
    ~HOLO"""
    <div>
      <h2>Pricing</h2>
      <p>
        <Link to={CheckoutPage}>Proceed to Checkout</Link>
      </p>
    </div>
    """
  end
end
