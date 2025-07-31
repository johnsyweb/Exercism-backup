defmodule Diamond do
  require Integer

  @doc """
  Given a letter, it prints a diamond starting with 'A',
  with the supplied letter at the widest point.
  """
  @spec build_shape(char) :: String.t
  def build_shape(letter) do
    letter |> top |> reflect |> Enum.join("\n") |> terminate
  end

  defp top(letter), do: ?A..letter |> Enum.map(&(line(&1, letter - ?A + 1)))
  defp reflect(list), do: list ++ (list |> Enum.reverse |> tl)

  defp line(letter = ?A, size) do
    outside_spaces(letter, size) <>
      stringify(letter) <>
      outside_spaces(letter, size)
  end

  defp line(letter, size) do
    outside_spaces(letter, size) <>
      stringify(letter) <>
      inside_spaces(letter) <>
      stringify(letter) <>
      outside_spaces(letter, size)
  end

  defp inside_spaces(letter), do: spaces(2 * (letter - ?A) - 1)
  defp outside_spaces(letter, size), do: spaces(size - letter + ?A - 1)
  defp spaces(number), do: String.duplicate(" ", number)
  defp stringify(letter), do: to_string([letter])
  defp terminate(s), do: s <> "\n"
end