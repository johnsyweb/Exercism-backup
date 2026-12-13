defmodule Hexadecimal do
  @doc """
    Accept a string representing a hexadecimal value and returns the
    corresponding decimal value.
    It returns the integer 0 if the hexadecimal is invalid.
    Otherwise returns an integer representing the decimal value.

    ## Examples

      iex> Hexadecimal.to_decimal("invalid")
      0

      iex> Hexadecimal.to_decimal("af")
      175

  """

  @spec to_decimal(binary) :: integer
  def to_decimal(hex) do
    hex |>
      String.downcase |>
      String.to_charlist |>
      Enum.reverse |>
      do_decimal(1, 0)
  end

  defp do_decimal([], _, acc), do: acc

  defp do_decimal([digit | rest], multiplier, acc) when digit in ?0..?9 do
    do_decimal(rest, multiplier * 16, (digit - ?0) * multiplier + acc)
  end

  defp do_decimal([digit | rest], multiplier, acc) when digit in ?a..?f do
    do_decimal(rest, multiplier * 16, (10 + digit - ?a) * multiplier + acc)
  end

  defp do_decimal(_, _, _), do: 0
end