defmodule SaddlePoints do
  defstruct matrix: nil, rows: nil, columns: nil

  def new(str) do
    rows = parse_rows(str)
    %SaddlePoints{matrix: rows, rows: length(rows), columns: length(hd(rows))}
  end

  @doc """
  Parses a string representation of a matrix
  to a list of rows
  """
  @spec rows(String.t()) :: [[integer]]
  def rows(str) do
    new(str).matrix
  end

  @doc """
  Parses a string representation of a matrix
  to a list of columns
  """
  @spec columns(String.t()) :: [[integer]]
  def columns(str) do
    matrix = new(str)
    Enum.map(0..(matrix.columns - 1), &(column(matrix, &1)))
  end

  @doc """
  Calculates all the saddle points from a string
  representation of a matrix
  """
  @spec saddle_points(String.t()) :: [{integer, integer}]
  def saddle_points(str) do
    matrix = new(str)
    matrix |> points |> Enum.filter(&(saddle_point?(matrix, &1)))
  end

  defp saddle_point?(matrix, point = {row, column}) do
    here = point(matrix, point)
    here == (matrix |> row(row) |> Enum.max) and
      here == (matrix |> column(column) |> Enum.min)
  end

  defp row(matrix, row) do
    Enum.at(matrix.matrix, row)
  end

  defp column(matrix, column) do
    matrix.matrix |> Enum.map(&Enum.at(&1, column))
  end

  defp point(matrix, {row, column}) do
    matrix.matrix |> Enum.at(row) |> Enum.at(column)
  end

  defp points(matrix) do
    for c <- 0..(matrix.columns - 1), r <- 0..(matrix.rows - 1), do: {r, c}
  end

  defp parse_rows(str) do
    str |> String.split("\n") |> Enum.map(&row/1)
  end

  defp row(str) do
    str |> String.split |> Enum.map(&String.to_integer/1)
  end
end