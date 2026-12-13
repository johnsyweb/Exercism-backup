defmodule Luhn do
  @doc """
  Calculates the total checksum of a number
  """
  @spec checksum(String.t()) :: integer
  def checksum(number) do
    number |>
      String.to_integer |>
      Integer.digits |>
      Enum.reverse |>
      double_alternate |>
      Enum.sum
  end

  defp double_alternate([]), do: []
  defp double_alternate([solo]), do: [solo]
  defp double_alternate([a, b | rest]) when b < 5, do: [a, 2 * b | double_alternate(rest)]
  defp double_alternate([a, b | rest]), do: [a, 2 * b - 9 | double_alternate(rest)]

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