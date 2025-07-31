defmodule Raindrops do
  @doc """
  Returns a string based on raindrop factors.

  - If the number contains 3 as a prime factor, output 'Pling'.
  - If the number contains 5 as a prime factor, output 'Plang'.
  - If the number contains 7 as a prime factor, output 'Plong'.
  - If the number does not contain 3, 5, or 7 as a prime factor,
    just pass the number's digits straight through.
  """
  @spec convert(pos_integer) :: String.t
  def convert(number) do
    "" |> pling(number)
       |> plang(number)
       |> plong(number)
       |> stringify(number)
 
  end

  defp pling(s, number) when rem(number, 3) == 0, do: s <> "Pling"
  defp pling(s, _), do: s

  defp plang(s, number) when rem(number, 5) == 0, do: s <> "Plang"
  defp plang(s, _), do: s

  defp plong(s, number) when rem(number, 7) == 0, do: s <> "Plong"
  defp plong(s, _), do: s

  defp stringify("", number), do: to_string(number)
  defp stringify(s, _), do: s
end