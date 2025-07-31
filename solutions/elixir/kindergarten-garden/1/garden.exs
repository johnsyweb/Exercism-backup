defmodule Garden do
  @plants %{
    "G" => :grass,
    "C" => :clover,
    "R" => :radishes,
    "V" => :violets,
  }

  @default_students ~w(
    alice
    bob
    charlie
    david
    eve
    fred
    ginny
    harriet
    ileana
    joseph
    kincaid
    larry
  )a

  @doc """
  Accepts a string representing the arrangement of cups on a windowsill and a
  list with names of students in the class. The student names list does not
  have to be in alphabetical order.

  It decodes that string into the various gardens for each student and returns
  that information in a map.
  """

  @spec info(String.t(), list) :: map
  def info(info_string, student_names \\ @default_students) do
    students = Enum.sort(student_names)
    garden = init_garden(students)
    info_string |> to_plots |> assign_to_students(students, garden)
  end

  def init_garden(students) do
    Enum.reduce(students, %{}, fn(student, acc) -> Map.put(acc, student, {}) end)
  end

  def to_plots(sills) do
    sills |>
      String.split("\n") |>
      Enum.map(&decode_sill_string/1) |>
      List.zip |>
      Enum.chunk(2) |>
      Enum.map(&arrange_garden/1)
  end

  def arrange_garden([{a, b}, {c, d}]) do
    {a, c, b, d}
  end

  def decode_sill_string(sill_string) do
    sill_string |>
      String.graphemes |>
      Enum.map(&to_plant/1)
  end

  def assign_to_students(plots, students, garden) do
    students |>
      Enum.zip(plots) |>
      Enum.reduce(garden, fn({student, plot}, acc) -> %{acc | student => plot} end)
  end

  def to_plant(code) do
    Map.get(@plants, code)
  end
end