defmodule HologramSkeleton.UriEncodePage do
  use Hologram.Page

  route "/uri-encode"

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
    <div style="font-family: monospace;">
      <h3>Server</h3>
      <ul>
        <li>UTF-8: {@server.utf8} ({@server.utf8_bytes} bytes)</li>
        <li>Raw binary byte_size: {@server.raw_bytes}</li>
        <li>Truthy predicate: {@server.truthy}</li>
      </ul>

      {%if @client}
        <h3>Client</h3>
        <ul>
          <li>UTF-8: {@client.utf8} ({@client.utf8_bytes} bytes)</li>
          <li>Raw binary byte_size: {@client.raw_bytes}</li>
          <li>Truthy predicate: {@client.truthy}</li>
        </ul>
      {/if}
    </div>
    """
  end

  defp compute do
    utf8 = URI.encode("café au lait", fn c -> c != ?\s end)
    raw = URI.encode(<<255>>, fn _ -> true end)
    truthy = URI.encode("ab", fn c -> if c == ?a, do: :keep, else: nil end)

    %{
      utf8: utf8,
      utf8_bytes: byte_size(utf8),
      raw_bytes: byte_size(raw),
      truthy: truthy
    }
  end
end
