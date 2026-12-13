defmodule Phone do
  @doc """
  Remove formatting from a phone number.

  Returns "0000000000" if phone number is not valid
  (10 digits or "1" followed by 10 digits)

  ## Examples

  iex> Phone.number("212-555-0100")
  "2125550100"

  iex> Phone.number("+1 (212) 555-0100")
  "2125550100"

  iex> Phone.number("+1 (212) 055-0100")
  "0000000000"

  iex> Phone.number("(212) 555-0100")
  "2125550100"

  iex> Phone.number("867.5309")
  "0000000000"
  """
  @spec number(String.t) :: String.t
  def number(raw) do
    raw |> parts |> validate |> simple_format
  end

  defp simple_format(nil), do: "0000000000"
  defp simple_format(%{"area" => area, "exchange" => exchange, "line" => line}) do
    area <> exchange <> line
  end

  @doc """
  Extract the area code from a phone number

  Returns the first three digits from a phone number,
  ignoring long distance indicator

  ## Examples

  iex> Phone.area_code("212-555-0100")
  "212"

  iex> Phone.area_code("+1 (212) 555-0100")
  "212"

  iex> Phone.area_code("+1 (012) 555-0100")
  "000"

  iex> Phone.area_code("867.5309")
  "000"
  """
  @spec area_code(String.t) :: String.t
  def area_code(raw) do
    raw |> parse |> area_format
  end

  defp area_format(nil), do: "000"
  defp area_format(%{"area" => area}), do: area

  @doc """
  Pretty print a phone number

  Wraps the area code in parentheses and separates
  exchange and subscriber number with a dash.

  ## Examples

  iex> Phone.pretty("212-555-0100")
  "(212) 555-0100"

  iex> Phone.pretty("212-155-0100")
  "(000) 000-0000"

  iex> Phone.pretty("+1 (303) 555-1212")
  "(303) 555-1212"

  iex> Phone.pretty("867.5309")
  "(000) 000-0000"
  """
  @spec pretty(String.t) :: String.t
  def pretty(raw) do
    raw |> parse |> pretty_format
  end

  defp pretty_format(nil), do: "(000) 000-0000"
  defp pretty_format(%{"area" => area, "exchange" => exchange, "line" => line}) do
    "(#{area}) #{exchange}-#{line}"
  end

  defp parse(raw) do
    raw |> parts |> validate
  end

  defp parts(raw) do
    Regex.named_captures(
      ~r/\A(?<country>\+?[[:digit:]]+)?[ ]?\(?(?<area>[[:digit:]]{3})\)?[ .-]?(?<exchange>[[:digit:]]{3})[.-]?(?<line>[[:digit:]]{4})\z/,
      raw
    )
  end

  defp validate(parts) do
    parts
      |> validate_country
      |> validate_area
      |> validate_exchange
  end

  defp validate_country(%{"country" => country}) when not country in ["", "1", "+1"], do: nil
  defp validate_country(parts), do: parts

  defp validate_area(%{"area" => <<head::binary-1, _rest::binary>>}) when head in ["0", "1"], do: nil
  defp validate_area(parts), do: parts

  defp validate_exchange(%{"exchange" => <<head::binary-1, _rest::binary>>}) when head in ["0", "1"], do: nil
  defp validate_exchange(parts), do: parts
end