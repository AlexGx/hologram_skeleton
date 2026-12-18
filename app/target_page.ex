defmodule HologramSkeleton.TargetPage do
  use Hologram.Page

  route "/target"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
    <h2>Target Page</h2>
    """
  end
end
