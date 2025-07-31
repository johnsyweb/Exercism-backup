defmodule Change do
  @doc """
    Determine the least number of coins to be given to the user such
    that the sum of the coins' value would equal the correct amount of change.
    It returns {:nope, "cannot change"} if it is not possible to compute the
    right amount of coins. Otherwise returns the tuple {:ok, list_of_coins}

    ## Examples

      iex> Change.generate([5, 10, 15], 3)
      {:nope, "cannot change"}

      iex> Change.generate([1, 5, 10], 18)
      {:ok, [1, 1, 1, 5, 10]}

  """

  @spec generate(list, integer) :: {:ok, list} | {:nope, String.t}
  def generate(coins, target) do
    do_generate(Enum.sort_by(coins, &(-&1)), target, [])
  end

  def do_generate([], _, possibilities) do
    possibilities |> Enum.filter(&(&1 != :nope)) |> least_coins
  end

  def do_generate(coins=[_|t], target, possibilities) do
    do_generate(t,
      target,
      [select_coins(coins, target, []) | possibilities]
    )
  end

  def least_coins([]) do
    {:error, "cannot change"}
  end

  def least_coins(candidates) do
    {:ok, Enum.min_by(candidates, &(length(&1)))}
  end

  def select_coins([], 0, result), do: result
  def select_coins([], _, _), do: :nope

  def select_coins([h | t], target, result) when h > target do
    select_coins(t, target, result)
  end

  def select_coins(coins=[h | t], target, result) do
    case select_coins(coins, target - h, [h | result]) do
      :nope -> select_coins(t, target, result)
      ok -> ok
    end
  end
end