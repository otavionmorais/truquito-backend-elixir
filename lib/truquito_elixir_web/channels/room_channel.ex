defmodule TruquitoElixirWeb.RoomChannel do
  require Logger
  use Phoenix.Channel
  alias TruquitoElixir.Deck, as: Deck

  def join("room:" <> room_id, %{"user_name" => user_name}, socket) do
    user_id = socket.assigns.user_id

    players =
      TruquitoElixir.Room.start_or_join(room_id, %{user_id: user_id, user_name: user_name})

    Logger.debug("Player #{user_name}(#{user_id}) entered room #{room_id}.")

    room_data = %{
      user_id: user_id,
      user_name: user_name,
      players: get_players_for_join(players, user_id)
    }

    send(self(), {:after_join, room_data})

    {:ok, room_data, assign(socket, room_id: room_id)}
  end

  def handle_info({:after_join, payload}, socket) do
    broadcast_from!(
      socket,
      "room:player:entered",
      Map.put(payload, :players, get_players_for_notification(payload.players))
    )

    {:noreply, socket}
  end

  def terminate(_reason, socket) do
    user_id = socket.assigns.user_id
    room_id = socket.assigns.room_id

    players = TruquitoElixir.Room.remove_player(room_id, user_id)
    Logger.debug("Player #{user_id} left room #{room_id}.")

    broadcast!(socket, "room:player:left", %{
      user_id: user_id,
      players: get_players_for_notification(players)
    })

    :ok
  end

  defp get_players_for_join(players, my_user_id) do
    Enum.map(players, fn
      %{user_id: ^my_user_id} = player ->
        player

      %{cards: cards} = player ->
        %{player | cards: Enum.map(cards, fn _ -> Deck.get_hidden_card() end)}
    end)
  end

  defp get_players_for_notification(players) when is_list(players) do
    Enum.map(players, fn
      player -> %{player | cards: Enum.map(player.cards, fn _ -> Deck.get_hidden_card() end)}
    end)
  end
end
