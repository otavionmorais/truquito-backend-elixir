defmodule TruquitoElixirWeb.RoomSocket do
  use Phoenix.Socket

  # Registra os channels que esse socket gerencia
  channel "room:*", TruquitoElixirWeb.RoomChannel

  @impl true
  def connect(_params, socket, _connect_info) do
    user_id = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    {:ok, assign(socket, :user_id, user_id)}
  end

  @impl true
  def id(_socket), do: nil
end
