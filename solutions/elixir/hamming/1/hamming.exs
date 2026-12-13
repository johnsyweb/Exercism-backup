defmodule Hamming do
  @doc """
  Returns number of differences between two strands of DNA, known as the Hamming Distance.

  ## Examples

  iex> Hamming.hamming_distance('AAGTCATA', 'TAGCGATC')
  {:ok, 4}
  """
  @spec hamming_distance([char], [char]) :: non_neg_integer
  def hamming_distance(strand1, strand2), do: do_hamming_distance(strand1, strand2, {:ok, 0})

  defp do_hamming_distance(s, s, result), do: result
  defp do_hamming_distance([n | s1], [n | s2], result), do: do_hamming_distance(s1, s2, result)
  defp do_hamming_distance([_ | s1], [_ | s2], {:ok, d}), do: do_hamming_distance(s1, s2, {:ok, d + 1})
  defp do_hamming_distance(_, _, _), do: {:error, "Lists must be the same length"}
end