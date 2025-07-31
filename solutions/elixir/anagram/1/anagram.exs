defmodule Anagram do
  @doc """
  Returns all candidates that are anagrams of, but not equal to, 'base'.
  """
  @spec match(String.t, [String.t]) :: [String.t]
  def match(base, candidates) do
    for c <- candidates,
      anagram?(String.downcase(base), String.downcase(c)),
      do: c
  end

  defp anagram?(same, same), do: false
  defp anagram?(left, right), do: sorted(left) == sorted(right)

  defp sorted(word), do: word |> String.graphemes |> Enum.sort
end