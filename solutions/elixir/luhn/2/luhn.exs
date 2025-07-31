defmodule Luhn do
  @doc """
  Calculates the total checksum of a number
  """
  @spec checksum(String.t()) :: integer
  def checksum(number) do
    number |> String.to_integer |> do_checksum(0)
  end

  def do_checksum(number, acc) when number < 10, do: number + acc
  def do_checksum(number, acc) when number < 50, do: 2 * div(number, 10) + rem(number, 10) + acc
  def do_checksum(number, acc) when number < 100, do: 2 * div(number, 10) + rem(number, 10) + acc - 9
  def do_checksum(number, acc), do: (number |> div(100) |> do_checksum(acc)) + (number |> rem(100) |> do_checksum(acc))

  @doc """
  Checks if the given number is valid via the luhn formula
  """
  @spec valid?(String.t()) :: boolean
  def valid?(number), do: number |> checksum |> rem(10) == 0

  @doc """
  Creates a valid number by adding the correct
  checksum digit to the end of the number
  """
  @spec create(String.t()) :: String.t()
  def create(number), do: number <> check_digit(number)

  defp check_digit(number) do
    number <> "0" |> checksum |> Kernel.*(9) |> rem(10) |> Integer.to_string
  end
end