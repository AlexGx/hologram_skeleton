defmodule HologramSkeleton.TargetPage do
  use Hologram.Page

  route "/target"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      <h2>Target Page</h2>
      <p>Check DevTools console</p>
      <script>
        console.log("window.location.pathname is:", window.location.pathname);
      </script>
    """
  end
end
