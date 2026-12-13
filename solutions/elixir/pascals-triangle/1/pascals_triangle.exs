defmodule PascalsTriangle do
  @doc """
  Calculates the rows of a pascal triangle
  with the given height
  """
  @spec rows(integer) :: [[integer]]
  def rows(num), do: Enum.map(1..num, &row/1)

  defp row(1), do: [1]
  defp row(n) do
    row(n - 1) |> zero_wrap |> Enum.chunk(2, 1) |> Enum.map(&Enum.sum/1)
  end

  defp zero_wrap(row), do: [0 | row] ++ [0]
end