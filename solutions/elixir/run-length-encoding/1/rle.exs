defmodule RunLengthEncoder do
  @doc """
  Generates a string where consecutive elements are represented as a data value and count.
  "AABBBCCCC" => "2A3B4C"
  For this example, assume all input are strings, that are all uppercase letters.
  It should also be able to reconstruct the data into its original form.
  "2A3B4C" => "AABBBCCCC"
  """
  @spec encode(String.t) :: String.t
  def encode(string) do
    string |> String.to_charlist |> do_encode('', 1, "")
  end


  defp do_encode([], last, 1, acc), do: acc <> to_string([last])
  defp do_encode([], last, last_count, acc), do: acc <> to_string(last_count) <> to_string([last])

  defp do_encode([head | tail], last, last_count, acc) when head == last do
    do_encode(tail, last, last_count + 1, acc)
  end

  defp do_encode([head | tail], last, last_count, acc) when head != last and last_count > 1 do
    do_encode(tail, head, 1, acc <> to_string(last_count) <> to_string([last]))
  end

  defp do_encode([head | tail], last, _, acc) when head != last do
    do_encode(tail, head, 1, acc <> to_string([last]))
  end

  @spec decode(String.t) :: String.t
  def decode(string) do
    string |> String.to_charlist |> do_decode(0, "")
  end

  defp do_decode([], 0, acc), do: acc

  defp do_decode([head | tail], count, acc) when head in ?0..?9 do
    head_as_string = to_string([head])
    new_count = count * 10 + String.to_integer(head_as_string)
    do_decode(tail, new_count, acc)
  end

  defp do_decode([head | tail], count, acc) when count > 1 do
    do_decode([head | tail], count - 1, acc <> to_string([head]))
  end

  defp do_decode([head | tail], _, acc), do: do_decode(tail, 0, acc <> to_string([head]))
end