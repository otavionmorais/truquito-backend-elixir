defmodule TruquitoElixir.Room do
  alias TruquitoElixir.Deck, as: Deck
  use GenServer

  def start_link(room_id) do
    initial_state = %{
      players: [],
      required_players: 2,
      round: 1,
      available_cards: Deck.get_full_deck()
    }

    GenServer.start_link(__MODULE__, initial_state, name: via(room_id))
  end

  def start_or_join(room_id, player_data) do
    case DynamicSupervisor.start_child(
           Truquito.RoomSupervisor,
           {__MODULE__, room_id}
         ) do
      {:ok, _} -> :ok
      {:error, {:already_started, _}} -> :ok
    end

    GenServer.call(via(room_id), {:add_player, player_data})
  end

  def remove_player(room_id, user_id) do
    GenServer.call(via(room_id), {:remove_player, user_id})
  end

  @impl true
  def init(state) do
    {:ok, state, Application.get_env(:truquito_elixir, :room_timeout)}
  end

  @impl true
  def handle_call({:add_player, player_data}, _from, state) do
    {player_cards, remaining_cards} = Deck.get_random_cards(state.available_cards, 3)

    new_state = %{
      state
      | players: [Map.put(player_data, :cards, player_cards) | state.players],
        available_cards: remaining_cards
    }

    {:reply, new_state.players, new_state}
  end

  @impl true
  def handle_call({:remove_player, user_id}, _from, state) do
    new_state = %{
      state
      | players: Enum.filter(state.players, fn player -> player.user_id != user_id end)
    }

    maybe_stop(new_state)
  end

  @impl true
  def handle_info(:timeout, state) do
    {:stop, :normal, state}
  end

  defp maybe_stop(%{players: players} = state) when length(players) == 0 do
    {:stop, :normal, players, state}
  end

  defp maybe_stop(%{players: players} = state) do
    {:reply, players, state}
  end

  defp via(room_id) do
    {:via, Registry, {Truquito.RoomRegistry, room_id}}
  end
end
