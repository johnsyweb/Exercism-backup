defmodule BracketPush do
  @doc """
  Checks that all the brackets and braces in the string are matched correctly, and nested correctly
  """
  @spec check_brackets(String.t) :: boolean
  def check_brackets(str) do
    str |> String.graphemes |> balanced?([])
  end

  defp balanced?([], []), do: true

  defp balanced?([bracket | t], stack)
    when bracket in ~w/ { [ (/,
      do: balanced?(t, [bracket | stack])

  defp balanced?([bracket | t], [c |stack])
    when bracket in ~w/ } ] )/,
      do: c == opening(bracket) and balanced?(t, stack)

  defp balanced?([_any_char | t], stack), do: balanced?(t, stack)
  defp balanced?([], _brackets_left_on_stack), do: false

  defp opening("}"), do: "{"
  defp opening("]"), do: "["
  defp opening(")"), do: "("
end