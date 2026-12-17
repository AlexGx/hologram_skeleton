defmodule HologramSkeleton.LinkPage do
  use Hologram.Page

  alias Hologram.UI.Link

  route "/link"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
    <div style="padding: 24px; font-family: sans-serif; max-width: 480px;">
      <h2>Link Prefetch</h2>
      <ul>
        <li>Right-click, middle-click, or Cmd/Ctrl+click any link below</li>
        <li>In browser dev tools Device Toolbar with touch mode, drag on a link to scroll or long-press it</li>
      </ul>

      <div style="display: flex; flex-direction: column; gap: 12px; margin-top: 16px;">
        {%for i <- 1..16}
          <Link
            to={HologramSkeleton.TargetPage}
            style="display: block; padding: 18px; border: 1px solid #ccc; border-radius: 6px;"
          >
            Target Link #{i}
          </Link>
        {/for}
      </div>
    </div>
    """
  end
end
