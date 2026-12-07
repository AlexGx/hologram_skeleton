defmodule HologramSkeleton.HomePage do
  use Hologram.Page

  alias Hologram.UI.Link

  route "/"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      <h1>Hello from Hologram!</h1>
      <Link to={HologramSkeleton.UserPostPage, id: 1, id_slug: "journey"}>Read post</Link>
    """
  end
end
