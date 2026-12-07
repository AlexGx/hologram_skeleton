defmodule HologramSkeleton.UserPostPage do
  use Hologram.Page

  route "/users/:username/posts/:slug"

  param :username, :string
  param :slug, :string

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      User <b>"{@username}"</b> post: <b>"{@slug}"</b>
    """
  end
end
