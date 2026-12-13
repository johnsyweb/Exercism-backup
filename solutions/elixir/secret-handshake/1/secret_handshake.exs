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
         |> reorder
  end

  defp translate(code) do
    commands = %{1 => "wink",
                 2 => "double blink",
                 4 => "close your eyes",
                 8 => "jump",
                 16 => :reverse
                }
    commands |> Enum.filter_map(
      fn {bit, _} -> (code &&& bit) != 0 end,
      fn {_, action} -> action end
    )
  end

  defp reorder(commands) do
    case Enum.reverse(commands) do
      [:reverse | rest] -> rest
      _ -> commands
    end
  end

  defp reorder(commands) do
    commands
  end
end