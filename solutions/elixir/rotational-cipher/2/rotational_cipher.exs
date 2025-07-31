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
         |> Enum.map(&(rot(&1, shift)))
         |> to_string
  end

  defp rot(char, shift) when char in ?a..?z do
    rot(char, shift, ?a)
  end

  defp rot(char, shift) when char in ?A..?Z do
    rot(char, shift, ?A)
  end       
   
  defp rot(char, _) do
    char
  end

  def rot(char, shift, offset) do
    rem(char - offset + shift, 26) + offset
  end
end