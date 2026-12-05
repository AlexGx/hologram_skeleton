defmodule HologramSkeleton.HomePage do
  use Hologram.Page

  alias Hologram.UI.Link

  route "/"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      <h1>Hello from Hologram!</h1>
      <p><Link to={HologramSkeleton.NoscriptPage}>Go to the &lt;noscript&gt; page</Link></p>
    """
  end
end
