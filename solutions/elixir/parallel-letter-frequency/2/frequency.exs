defmodule Frequency do
  @doc """
  Count letter frequency in parallel.

  Returns a map of characters to frequencies.

  The number of worker processes to use can be set with 'workers'.
  """
  @spec frequency([String.t], pos_integer) :: map
  def frequency(texts, workers) do
    texts |>
      Enum.join |>
      String.graphemes |>
      count_asynchronously(workers) |>
      Enum.reduce(%{}, &combine_counts/2)
  end

  @spec count_letters([String.t]) :: map
  def count_letters(char) do
    if Regex.match?(~r/^[[:alpha:]]$/u, char) do
      %{String.downcase(char) => 1}
    else
      %{}
    end
  end

  defp count_asynchronously(letters, workers) do
    Task.async_stream(
      letters, Frequency, :count_letters, [], max_concurrency: workers)
  end

  defp combine_counts({:ok, left}, right) do
    Map.merge(left, right, fn(_k, l, r) -> l + r end)
  end
end