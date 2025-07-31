defmodule SecretHandshake do
  use Bitwise

  @doc """
  Determine the actions of a secret handshake based on the binary
  representation of the given `code`.

  If the following bits are set, include the corresponding action in your list
  of commands, in order from lowest to highest.

  1 = wink
  10 = double blink
  100 = close your eyes
  1000 = jump

  10000 = Reverse the order of the operations in the secret handshake
  """
  @spec commands(code :: integer) :: list(String.t())
  def commands(code) do
    code |> translate
         |> reorder(code)
  end

  defp translate(code) do
    action_map = %{1 => "wink",
                 2 => "double blink",
                 4 => "close your eyes",
                 8 => "jump",
                }
    action_map |> Enum.filter_map(
      fn {bit, _} -> (code &&& bit) != 0 end,
      fn {_, action} -> action end
    )
  end

  defp reorder(actions, code) do
    case reverse(code) do
      true -> Enum.reverse(actions)
      _ -> actions
    end
  end

  def reverse(code) do
    (code &&& 16) == 16
  end
end