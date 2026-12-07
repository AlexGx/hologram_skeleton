defmodule HologramSkeleton.CategoryPage do
  use Hologram.Page

  route "/products/:category"

  param :category, :string

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      Category: <b>{@category}</b>
    """
  end
end
