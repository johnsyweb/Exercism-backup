defmodule Roman do
  @doc """
  Convert the number to a roman number.
  """
  @spec numerals(pos_integer) :: String.t
  def numerals(number), do: numerals(number, "")

  defp numerals(n, r) when n >= 1000, do: numerals(n - 1000, r <> "M")
  defp numerals(n, r) when n >= 900, do: numerals(n - 900, r <> "CM")
  defp numerals(n, r) when n >= 500, do: numerals(n - 500, r <> "D")
  defp numerals(n, r) when n >= 400, do: numerals(n - 400, r <> "CD")
  defp numerals(n, r) when n >= 100, do: numerals(n - 100, r <> "C")
  defp numerals(n, r) when n >= 90, do: numerals(n - 90, r <> "XC")
  defp numerals(n, r) when n >= 50, do: numerals(n - 50, r <> "L")
  defp numerals(n, r) when n >= 40, do: numerals(n - 40, r <> "XL")
  defp numerals(n, r) when n >= 10, do: numerals(n - 10, r <> "X")
  defp numerals(n, r) when n >= 9, do: numerals(n - 9, r <> "IX")
  defp numerals(n, r) when n >= 5, do: numerals(n - 5, r <> "V")
  defp numerals(n, r) when n >= 4, do: numerals(n - 4, r <> "IV")
  defp numerals(n, r) when n >= 1, do: numerals(n - 1, r <> "I")
  defp numerals(0, r), do: r
end