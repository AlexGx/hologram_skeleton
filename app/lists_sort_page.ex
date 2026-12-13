defmodule HologramSkeleton.ListsSortPage do
  use Hologram.Page

  route "/sort"

  layout HologramSkeleton.DefaultLayout

  state :server, :string
  state :client, :string, default: nil

  def init(_params, component, _server) do
    component
    |> put_state(:server, sort())
    |> put_action(:init_client)
  end

  def action(:init_client, _params, component) do
    put_state(component, :client, sort())
  end

  def template do
    ~HOLO"""
    <div style="font-family: monospace;">
      <p><strong>Server:</strong> {@server}</p>
      {%if @client}
        <p><strong>Client:</strong> {@client}</p>
      {/if}
    </div>
    """
  end

  defp sort do
    items = [{1, "first"}, {1, "second"}, {1, "third"}]
    sorted = :lists.sort(fn {k1, _}, {k2, _} -> k1 <= k2 end, items)
    Enum.map_join(sorted, ", ", fn {_k, label} -> label end)
  end
end
