defmodule Words do
  @doc """
  Count the number of words in the sentence.

  Words are compared case-insensitively.
  """
  @spec count(String.t) :: map
  def count(sentence) do
    Regex.scan(~r/[[:alnum:]-]+/u, sentence)
      |> List.flatten
      |> Enum.reduce(%{}, &count/2)
  end

  defp count(word, acc) do
    Map.update(acc, String.downcase(word), 1, &(&1 + 1))
  end
end