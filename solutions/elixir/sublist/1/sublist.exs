defmodule Sublist do
  @doc """
  Returns whether the first list is a sublist or a superlist of the second list
  and if not whether it is equal or unequal to the second list.
  """
  def compare(a, a), do: :equal
  def compare(a, b) do
    cond do
      sublist?(a, b) -> :sublist
      sublist?(b, a) -> :superlist
      true -> :unequal
    end
  end

  defp sublist?([], _), do: true
  defp sublist?(_, []), do: false
  defp sublist?(left=[head|left_tail], [head|right_tail]) do
    run?(left_tail, right_tail) or sublist?(left, right_tail)
  end
  defp sublist?(left, [_|right_tail]) do
    sublist?(left, right_tail)
  end

  defp run?([head|left_tail], [head|right_tail]) do
    run?(left_tail, right_tail)
  end
  defp run?([], _), do: true
  defp run?(_, _), do: false
end