defmodule HologramSkeleton.InspectPage do
  use Hologram.Page

  route "/inspect"

  layout HologramSkeleton.DefaultLayout

  state :server, :map
  state :client, :map, default: nil

  def init(_params, component, _server) do
    component
    |> put_state(:server, compute())
    |> put_action(:init_client)
  end

  def action(:init_client, _params, component) do
    put_state(component, :client, compute())
  end

  def template do
    ~HOLO"""
    <div style="font-family: monospace; padding: 20px;">
      <h3>Server</h3>
      <ul>
        <li>10..1//-1 &rarr; {@server.desc_1}</li>
        <li>10..1//-2 &rarr; {@server.desc_2}</li>
        <li>1..10//-1 &rarr; {@server.empty_neg}</li>
        <li>10..1//1  &rarr; {@server.empty_pos}</li>
      </ul>

      {%if @client}
        <h3>Client</h3>
        <ul>
          <li>10..1//-1 &rarr; {@client.desc_1}</li>
          <li>10..1//-2 &rarr; {@client.desc_2}</li>
          <li>1..10//-1 &rarr; {@client.empty_neg}</li>
          <li>10..1//1  &rarr; {@client.empty_pos}</li>
        </ul>
      {/if}
    </div>
    """
  end

  defp compute do
    %{
      desc_1: inspect(10..1//-1),
      desc_2: inspect(10..1//-2),
      empty_neg: inspect(1..10//-1),
      empty_pos: inspect(10..1//1)
    }
  end
end
