defmodule Grains do
  @doc """
  Calculate two to the power of the input minus one.
  """
  @spec square(pos_integer) :: pos_integer
  def square(number) when number in 1..64 do
    {:ok, do_square(number)}
  end

  def square(number) do
    {:error, "The requested square must be between 1 and 64 (inclusive)"}
  end

  defp do_square(1), do: 1
  defp do_square(n), do: 2 * do_square(n - 1)

  @doc """
  Adds square of each number from 1 to 64.
  """
  @spec total :: pos_integer
  def total do
    1..64 |>
      Enum.map(&square/1) |>
      Enum.reduce({:ok, 0}, fn({:ok, n}, {:ok, acc}) -> {:ok, n + acc} end)
  end
end