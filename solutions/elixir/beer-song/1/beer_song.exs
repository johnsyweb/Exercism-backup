defmodule BeerSong do
  @doc """
  Get a single verse of the beer song
  """
  @spec verse(integer) :: String.t
  def verse(0) do
    """
    No more bottles of beer on the wall, #{bottles(0)} of beer.
    Go to the store and buy some more, #{bottles(99)} of beer on the wall.
    """
  end

  def verse(number) do
    """
    #{bottles(number)} of beer on the wall, #{bottles(number)} of beer.
    Take #{article(number)} down and pass it around, #{bottles(number - 1)} of beer on the wall.
    """
  end

  defp article(1), do: "it"
  defp article(_), do: "one"

  defp bottles(0), do: "no more bottles"
  defp bottles(1), do: "1 bottle"
  defp bottles(n), do: "#{n} bottles"

  @doc """
  Get the entire beer song for a given range of numbers of bottles.
  """
  @spec lyrics(Range.t) :: String.t
  def lyrics(range \\ 99..0) do
    Enum.join((for n <- range, do: verse(n)), "\n")
  end
end