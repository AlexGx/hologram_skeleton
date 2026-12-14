defmodule HologramSkeleton.EventsReproPage do
  use Hologram.Page

  route "/select"

  layout HologramSkeleton.DefaultLayout

  state :selected, :string, default: ""

  def template do
    ~HOLO"""
    <div style="font-family: sans-serif;">
      <p>Select part of the text in each input:</p>

      <div style="display: flex; flex-direction: column; gap: 8px; max-width: 320px;">
        <input type="text" value="hologram" $select="on_select" />
        <input type="email" value="bart@hologram.page" $select="on_select" />
        <input type="number" value="123456" $select="on_select" />
      </div>

      <p>Event: <code>params.event.value</code>: <code>{inspect(@selected)}</code></p>

    </div>
    """
  end

  def action(:on_select, %{event: %{value: value}}, component) do
    put_state(component, :selected, value)
  end
end
