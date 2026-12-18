defmodule HologramSkeleton.LinkPage do
  use Hologram.Page

  alias Hologram.UI.Link

  route "/link"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
    <div style="padding: 24px; font-family: sans-serif;">
      <p>press mouse down on the blue half, move slightly right onto the pink half, and release</p>

      <Link
        to={HologramSkeleton.TargetPage}
        style="-webkit-user-drag: none; display: inline-flex; border: 2px solid #333; border-radius: 8px; overflow: hidden; text-decoration: none; color: #111;"
      >
        <span style="padding: 18px 24px; background: #e8f0fe;">
          1. Press mouse down here
        </span>
        <span style="padding: 18px 24px; background: #fce8e6;">
          2. Release mouse up here
        </span>
      </Link>
    </div>
    """
  end
end
