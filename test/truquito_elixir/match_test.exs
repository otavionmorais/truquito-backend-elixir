defmodule TruquitoElixir.RoomTest do
  use ExUnit.Case, async: true

  setup do
    room_id = "test-#{System.unique_integer([:positive])}"
    %{room_id: room_id}
  end

  test "primeiro jogador cria a partida e entra", %{room_id: room_id} do
    players = TruquitoElixir.Room.start_or_join(room_id, "uid1", %{"user_name" => "João"})
    assert map_size(players) == 1
    assert players["uid1"] == %{"user_name" => "João"}
  end

  test "segundo jogador entra na partida existente", %{room_id: room_id} do
    TruquitoElixir.Room.start_or_join(room_id, "uid1", %{"user_name" => "João"})
    players = TruquitoElixir.Room.start_or_join(room_id, "uid2", %{"user_name" => "Maria"})

    assert map_size(players) == 2
    assert Map.has_key?(players, "uid1")
    assert Map.has_key?(players, "uid2")
  end

  test "remover jogador retorna lista atualizada", %{room_id: room_id} do
    TruquitoElixir.Room.start_or_join(room_id, "uid1", %{"user_name" => "João"})
    TruquitoElixir.Room.start_or_join(room_id, "uid2", %{"user_name" => "Maria"})

    players = TruquitoElixir.Room.remove_player(room_id, "uid1")

    assert map_size(players) == 1
    refute Map.has_key?(players, "uid1")
    assert Map.has_key?(players, "uid2")
  end

  test "encerra o processo quando ultimo jogador sai", %{room_id: room_id} do
    TruquitoElixir.Room.start_or_join(room_id, "uid1", %{"user_name" => "João"})

    pid = GenServer.whereis({:via, Registry, {Truquito.RoomRegistry, room_id}})
    ref = Process.monitor(pid)

    TruquitoElixir.Room.remove_player(room_id, "uid1")

    assert_receive {:DOWN, ^ref, :process, ^pid, :normal}
  end
end
