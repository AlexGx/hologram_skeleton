defmodule HologramSkeleton.HomePage do
  use Hologram.Page

  alias Hologram.UI.Link

  route "/"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
    <h1>Hello from Hologram!</h1>
    <Link to={HologramSkeleton.CategoryPage, category: "shoes"}>Shoes</Link>
    """
  end
end
