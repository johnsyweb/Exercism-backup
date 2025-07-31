defmodule Isogram do
  @doc """
  Determines if a word or sentence is an isogram
  """
  @spec isogram?(String.t) :: boolean
  def isogram?(sentence) do
    sentence |> String.to_charlist |> unique_letters([])
  end

  def unique_letters([], letters), do: true

  def unique_letters([l|ls], letters)
  when not l in ?a..?z and not l in ?A..?Z do
    unique_letters(ls, [l | letters])
  end

  def unique_letters([l|ls], letters) do
    if l in letters do
      false
    else
      unique_letters(ls, [l | letters])
    end
  end
end