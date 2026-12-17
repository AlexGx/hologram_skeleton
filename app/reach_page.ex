defmodule HologramSkeleton.ReachPage do
  use Hologram.Page

  route "/reach"

  layout HologramSkeleton.DefaultLayout

  state :label, :string, default: "Small batches (2 items/load)"
  state :loaded, :integer, default: 2
  state :total, :integer, default: 30
  state :batch_size, :integer, default: 2
  state :calls, :integer, default: 0

  def template do
    ~HOLO"""
    <div>
      <h3>$reach_bottom repro</h3>

      <div style="display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 12px;">
        <button $click="small_batches">
          Small batches
        </button>
        <button $click="tab_a">
          Tab A
        </button>
        <button $click="tab_b">
          Tab B
        </button>
      </div>

      <p style="font-family: monospace; margin: 8px 0;">
        Mode: <strong>{@label}</strong><br />
        Loaded: <strong>{@loaded} / {@total}</strong> (load_more calls: {@calls})
      </p>

      <div
        $reach_bottom="load_more"
        style="height: 300px; overflow: auto; border: 2px solid #333;"
      >
        {%for i <- 1..@loaded}
          <div style="height: 40px; line-height: 40px; padding: 0 12px; border-bottom: 1px solid #ddd; box-sizing: border-box;">
            Item {i} (40px)
          </div>
        {/for}
      </div>
    </div>
    """
  end

  def action(:load_more, _params, component) do
    %{loaded: loaded, total: total, batch_size: batch_size, calls: calls} =
      component.state

    put_state(component,
      loaded: min(loaded + batch_size, total),
      calls: calls + 1
    )
  end

  def action(:small_batches, _params, component) do
    put_state(component,
      label: "Small batches (2 items/load)",
      loaded: 2,
      total: 30,
      batch_size: 2,
      calls: 0
    )
  end

  def action(:tab_a, _params, component) do
    put_state(component,
      label: "Tab A (16 items, 8/load)",
      loaded: 8,
      total: 16,
      batch_size: 8,
      calls: 0
    )
  end

  def action(:tab_b, _params, component) do
    put_state(component,
      label: "Tab B (40 items, 5/load)",
      loaded: 5,
      total: 40,
      batch_size: 5,
      calls: 0
    )
  end
end
