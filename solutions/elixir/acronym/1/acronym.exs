defmodule Acronym do
  @doc """
  Generate an acronym from a string.
  "This is a string" => "TIAS"
  """
  @spec abbreviate(String.t()) :: String.t()
  def abbreviate(string) do
    string |> String.split
           |> Enum.map(&initial/1)
           |> Enum.join
  end

  defp initial(<<head::binary-1, tail::binary>>) do
    if (Regex.match?(~r/[[:alpha:]]/u, head)) do
      String.upcase(head) <> capitals(tail)
    else
      capitals(tail)
    end
  end

  defp capitals("") do
    ""
  end

  defp capitals(<<head::binary-1, tail::binary>>) do
    if (Regex.match?(~r/[A-Z]/, head)) do
      head <> capitals(tail)
    else
      capitals(tail)
    end
  end
end