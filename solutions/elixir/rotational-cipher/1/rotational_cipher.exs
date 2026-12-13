defmodule RotationalCipher do
  @doc """
  Given a plaintext and amount to shift by, return a rotated string.

  Example:
  iex> RotationalCipher.rotate("Attack at dawn", 13)
  "Nggnpx ng qnja"
  """
  @spec rotate(text :: String.t(), shift :: integer) :: String.t()
  def rotate(text, shift) do
    text |> String.to_charlist
         |> Enum.map(fn(char) -> rot(char, shift) end)
         |> to_string
  end

  defp rot(char, shift) when ?a <= char and char <= ?z do
    offset = ?a
    delta = char - offset
    rem(delta + shift, 26) + offset
  end

  defp rot(char, shift) when ?A <= char and char <= ?Z do
    offset = ?A
    delta = char - offset
    rem(delta + shift, 26) + offset
  end

  defp rot(char, _) do
    char
  end

end