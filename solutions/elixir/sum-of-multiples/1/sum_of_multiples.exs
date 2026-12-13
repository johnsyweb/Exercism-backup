defmodule SumOfMultiples do
  @doc """
  Adds up all numbers from 1 to a given end number that are multiples of the factors provided.
  """
  @spec to(non_neg_integer, [non_neg_integer]) :: non_neg_integer
  def to(limit, factors) do
    sum(for i <-1..(limit - 1), multiple_of(i, factors), do: i)
  end

  defp multiple_of(_, []), do: false
  defp multiple_of(i, [head | tail]) do
    rem(i, head) == 0 or multiple_of(i, tail)
  end

  defp sum([]), do: 0
  defp sum([head | tail]), do: head + sum(tail)
end