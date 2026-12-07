defmodule HologramSkeleton.ShoeSizeGuidePage do
  use Hologram.Page

  route "/products/shoes/size-guide"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      Shoe Size Guide
    """
  end
end
