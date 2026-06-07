defmodule TruquitoElixir.Deck do
  def get_full_deck do
    [
      # Ace
      %{id: "00", name: "Ace of spades", symbol: "A♠"},
      %{id: "01", name: "Ace of hearts", symbol: "A♥"},
      %{id: "02", name: "Ace of diamonds", symbol: "A♦"},
      %{id: "03", name: "Ace of clubs", symbol: "A♣"},
      # Two
      %{id: "10", name: "Two of spades", symbol: "2♠"},
      %{id: "11", name: "Two of hearts", symbol: "2♥"},
      %{id: "12", name: "Two of diamonds", symbol: "2♦"},
      %{id: "13", name: "Two of clubs", symbol: "2♣"},
      # Three
      %{id: "20", name: "Three of spades", symbol: "3♠"},
      %{id: "21", name: "Three of hearts", symbol: "3♥"},
      %{id: "22", name: "Three of diamonds", symbol: "3♦"},
      %{id: "23", name: "Three of clubs", symbol: "3♣"},
      # Four
      %{id: "30", name: "Four of spades", symbol: "4♠"},
      %{id: "31", name: "Four of hearts", symbol: "4♥"},
      %{id: "32", name: "Four of diamonds", symbol: "4♦"},
      %{id: "33", name: "Four of clubs", symbol: "4♣"},
      # Five
      %{id: "40", name: "Five of spades", symbol: "5♠"},
      %{id: "41", name: "Five of hearts", symbol: "5♥"},
      %{id: "42", name: "Five of diamonds", symbol: "5♦"},
      %{id: "43", name: "Five of clubs", symbol: "5♣"},
      # Six
      %{id: "50", name: "Six of spades", symbol: "6♠"},
      %{id: "51", name: "Six of hearts", symbol: "6♥"},
      %{id: "52", name: "Six of diamonds", symbol: "6♦"},
      %{id: "53", name: "Six of clubs", symbol: "6♣"},
      # Seven
      %{id: "60", name: "Seven of spades", symbol: "7♠"},
      %{id: "61", name: "Seven of hearts", symbol: "7♥"},
      %{id: "62", name: "Seven of diamonds", symbol: "7♦"},
      %{id: "63", name: "Seven of clubs", symbol: "7♣"},
      # Queen
      %{id: "70", name: "Queen of spades", symbol: "Q♠"},
      %{id: "71", name: "Queen of hearts", symbol: "Q♥"},
      %{id: "72", name: "Queen of diamonds", symbol: "Q♦"},
      %{id: "73", name: "Queen of clubs", symbol: "Q♣"},
      # Jack
      %{id: "80", name: "Jack of spades", symbol: "J♠"},
      %{id: "81", name: "Jack of hearts", symbol: "J♥"},
      %{id: "82", name: "Jack of diamonds", symbol: "J♦"},
      %{id: "83", name: "Jack of clubs", symbol: "J♣"},
      # King
      %{id: "90", name: "King of spades", symbol: "K♠"},
      %{id: "91", name: "King of hearts", symbol: "K♥"},
      %{id: "92", name: "King of diamonds", symbol: "K♦"},
      %{id: "93", name: "King of clubs", symbol: "K♣"}
    ]
  end

  def get_hidden_card do
    %{id: "99", name: "Hidden card", symbol: nil}
  end

  def get_random_cards(available_cards, quantity) do
    selected = Enum.take_random(available_cards, quantity)
    remaining = available_cards -- selected
    {selected, remaining}
  end
end
