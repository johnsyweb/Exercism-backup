defmodule FlattenArray do
  @doc """
    Accept a list and return the list flattened without nil values.

    ## Examples

      iex> FlattenArray.flatten([1, [2], 3, nil])
      [1,2,3]

      iex> FlattenArray.flatten([nil, nil])
      []

  """

  @spec flatten(list) :: list
  def flatten(list), do: do_flatten(list, [])

  defp do_flatten([h|t], acc), do: do_flatten(h, do_flatten(t, acc))
  defp do_flatten(elem, acc) when elem in [[], nil], do: acc
  defp do_flatten(elem, acc), do: [elem | acc]
end