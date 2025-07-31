defmodule AllYourBase do
  @doc """
  Given a number in base a, represented as a sequence of digits, converts it to base b,
  or returns nil if either of the bases are less than 2
  """

  @spec convert(list, integer, integer) :: list
  def convert([], _, _), do: nil
  def convert(_, base_a, base_b) when base_a < 2 or base_b < 2, do: nil
  def convert(digits, base_a, base_b),
    do: digits |> from_base(base_a, 0) |> to_base(base_b)

  defp from_base([], _, acc), do: acc
  defp from_base(digits = [d | ds], base, acc)
  when d in 0..(base - 1),
    do: from_base(ds, base, d * round(:math.pow(base, length(digits) - 1)) + acc)
  defp from_base(_, _, _), do: nil

  defp to_base(nil, _), do: nil
  defp to_base(n, base) when n < base, do: [n]
  defp to_base(n, base), do: to_base(div(n, base), base) ++ [rem(n, base)]
end