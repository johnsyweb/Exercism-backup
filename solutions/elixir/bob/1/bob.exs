defmodule Bob do
  def hey(input) do
    cond do
      asking?(input) -> "Sure."
      shouting?(input) -> "Whoa, chill out!"
      silent?(input) -> "Fine. Be that way!"
      true -> "Whatever."
    end
  end

  defp asking?(input) do
    String.ends_with?(input, "?")
  end

  defp shouting?(input) do
    String.upcase(input) == input and String.downcase(input) != input
  end

  defp silent?(input) do
    String.strip(input) == ""
  end
end