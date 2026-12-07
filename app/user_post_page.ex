defmodule HologramSkeleton.UserPostPage do
  use Hologram.Page

  route "/users/:id/posts/:id_slug"

  param :id, :integer
  param :id_slug, :string

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      User <b>{@id}</b> post: "{@id_slug}"
    """
  end
end
