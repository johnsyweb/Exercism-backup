defmodule BracketPush do
  @doc """
  Checks that all the brackets and braces in the string are matched correctly, and nested correctly
  """
  @spec check_brackets(String.t) :: boolean
  def check_brackets(str) do
    str |> String.graphemes |> balanced?([])
  end

  defp balanced?([], []), do: true
  defp balanced?(["[" | t], stack), do: balanced?(t, ["[" | stack])
  defp balanced?(["]" | t], ["[" | stack]), do: balanced?(t, stack)
  defp balanced?(["{" | t], stack), do: balanced?(t, ["{" | stack])
  defp balanced?(["}" | t], ["{" | stack]), do: balanced?(t, stack)
  defp balanced?(["(" | t], stack), do: balanced?(t, ["(" | stack])
  defp balanced?([")" | t], ["(" | stack]), do: balanced?(t, stack)
  defp balanced?([bracket | t], _) when bracket in ~w/{ [ ( ) ] }/, do: false
  defp balanced?([_h | t], stack), do: balanced?(t, stack)
  defp balanced?([], _), do: false
end