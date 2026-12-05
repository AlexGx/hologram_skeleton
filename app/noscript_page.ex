defmodule HologramSkeleton.NoscriptPage do
  use Hologram.Page

  route "/noscript"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
      <h1>&lt;noscript&gt; repro</h1>
      <noscript><img src="/noscript-pixel.gif" /></noscript>
    """
  end
end
