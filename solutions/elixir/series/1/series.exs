defmodule StringSeries do
  @doc """
  Given a string `s` and a positive integer `size`, return all substrings
  of that size. If `size` is greater than the length of `s`, or less than 1,
  return an empty list.
  """
  @spec slices(s :: String.t(), size :: integer) :: list(String.t())
  def slices(s, size) do
    s |> String.to_charlist |> _slices(size)
  end

  defp _slices(s, size) when length(s) >= size and size > 0 do
    head = Enum.take(s, size)
    [_head | tail] = s
    [to_string(head)| _slices(tail, size)]
  end

  defp _slices(_s, _size) do
    ''
  end
end