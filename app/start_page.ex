defmodule HologramSkeleton.StartPage do
  use Hologram.Page

  alias Hologram.UI.Link
  alias HologramSkeleton.TargetPage

  route "/start"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      <h2>Source Page</h2>
      <p>
        <Link to={TargetPage}>Go to Target page</Link>
      </p>
    """
  end
end
