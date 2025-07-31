defmodule BinarySearch do
  @doc """
    Searches for a key in the tuple using the binary search algorithm.
    It returns :not_found if the key is not in the tuple.
    Otherwise returns {:ok, index}.

    ## Examples

      iex> BinarySearch.search({}, 2)
      :not_found

      iex> BinarySearch.search({1, 3, 5}, 2)
      :not_found

      iex> BinarySearch.search({1, 3, 5}, 5)
      {:ok, 2}

  """

  @spec search(tuple, integer) :: {:ok, integer} | :not_found
  def search(numbers, key) do
    binary_search(numbers, key, 0, tuple_size(numbers) - 1)
  end

  defp binary_search(_, _, l, r) when l > r, do: :not_found
  defp binary_search(numbers, key, l, r) do
    m = div(l + r, 2)
    v = elem(numbers, m)
    cond do
      v < key -> binary_search(numbers, key, m + 1, r)
      v > key -> binary_search(numbers, key, l, m - 1)
      v == key -> {:ok, m}
    end
  end
end