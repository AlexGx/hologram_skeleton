defmodule HologramSkeleton.CheckoutPage do
  use Hologram.Page

  alias Hologram.UI.Link
  alias HologramSkeleton.AnalyticsLayout
  alias HologramSkeleton.PricingPage

  route "/checkout"

  layout AnalyticsLayout

  def template do
    ~HOLO"""
    <div>
      <h2>Checkout</h2>
      <p>
        <Link to={PricingPage}>Go to Pricing</Link>
      </p>
      <script>
        {%raw}
          window.plausible("Checkout", {props: {plan: "pro"}});
        {/raw}
      </script>
    </div>
    """
  end
end
