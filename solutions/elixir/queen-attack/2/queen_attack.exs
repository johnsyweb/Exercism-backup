defmodule Queens do
  @type t :: %Queens{ black: {integer, integer}, white: {integer, integer} }
  defstruct black: nil, white: nil

  @doc """
  Creates a new set of Queens
  """
  @spec new() :: Queens.t()
  @spec new({integer, integer}, {integer, integer}) :: Queens.t()
  def new(white \\ {0, 3}, black \\ {7, 3}) do
    if white == black, do: raise ArgumentError
    %Queens{white: white, black: black}
  end

  @doc """
  Gives a string reprentation of the board with
  white and black queen locations shown
  """
  @spec to_string(Queens.t()) :: String.t()
  def to_string(queens) do
    Enum.map_join(0..7, "\n", &rank(&1, queens))
  end

  defp rank(rank, queens) do
    Enum.map_join(0..7, " ", &square({rank, &1}, queens))
  end

  defp square(coord, queens) do
    case queens do
      %Queens{white: ^coord} -> "W"
      %Queens{black: ^coord} -> "B"
      _empty -> "_"
    end
  end

  @doc """
  Checks if the queens can attack each other
  """
  @spec can_attack?(Queens.t()) :: boolean
  def can_attack?(%Queens{ black: {bx, by}, white: {wx, wy} }) do
    bx == wx or by == wy or (abs(bx - wx) == abs(by - wy))
  end
end