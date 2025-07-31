defmodule Frequency do
  @doc """
  Count letter frequency in parallel.

  Returns a map of characters to frequencies.

  The number of worker processes to use can be set with 'workers'.
  """
  @spec frequency([String.t], pos_integer) :: map
  def frequency(texts, workers) do
    texts |>
      count_asynchronously(workers) |>
      Enum.reduce(%{}, &combine_counts/2)
  end

  @spec count_letters([String.t]) :: map
  def count_letters(text) do
    ~r/[[:alpha:]]/u |>
      Regex.scan(text) |>
      Enum.reduce(%{}, fn([letter], count) ->
        Map.update(count, String.downcase(letter), 1, &(&1 + 1))
      end)
  end

  defp count_asynchronously(texts, workers) do
    Task.async_stream(
      texts, Frequency, :count_letters, [], max_concurrency: workers)
  end

  defp combine_counts({:ok, left}, right) do
    Map.merge(left, right, fn(_k, l, r) -> l + r end)
  end
end