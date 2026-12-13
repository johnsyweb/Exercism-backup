defmodule BeerSong do
  @doc """
  Get a single verse of the beer song
  """
  @spec verse(integer) :: String.t
  def verse(number) do
    """
    #{String.capitalize(bottles(number))} of beer on the wall, #{bottles(number)} of beer.
    #{action(number)}, #{bottles(number - 1)} of beer on the wall.
    """
  end

  defp action(0), do: "Go to the store and buy some more"
  defp action(n), do: "Take #{article(n)} down and pass it around"

  defp article(1), do: "it"
  defp article(_), do: "one"

  defp bottles(-1), do: "99 bottles"
  defp bottles(0), do: "no more bottles"
  defp bottles(1), do: "1 bottle"
  defp bottles(n), do: "#{n} bottles"

  @doc """
  Get the entire beer song for a given range of numbers of bottles.
  """
  @spec lyrics(Range.t) :: String.t
  def lyrics(range \\ 99..0) do
    Enum.map_join(range, "\n", &verse/1)
  end
end