defmodule Binary do
  @doc """
  Convert a string containing a binary number to an integer.

  On errors returns 0.
  """
  @spec to_decimal(String.t) :: non_neg_integer
  def to_decimal(string) do
    string |> String.graphemes |>
      Enum.reverse |>
      Enum.with_index |>
      Enum.map(&bit_value/1) |>
      Enum.reduce(0, &combine_bits/2) |>
      present
  end

  defp bit_value({"1", position}), do: :math.pow(2, position)
  defp bit_value({"0", _}), do: 0
  defp bit_value({_, _}), do: :error

  defp combine_bits(left, right) when :error in [left, right], do: :error
  defp combine_bits(left, right), do: left + right

  defp present(:error), do: 0
  defp present(result), do: result
end