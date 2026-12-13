defmodule Garden do
  @plot_width 2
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
  )a # not an evil-mode typo, but making this a list of atoms!

  @doc """
  Accepts a string representing the arrangement of cups on a windowsill and a
  list with names of students in the class. The student names list does not
  have to be in alphabetical order.

  It decodes that string into the various gardens for each student and returns
  that information in a map.
  """

  @spec info(String.t(), list) :: map
  def info(info_string, student_names \\ @default_students) do
    to_plots(
      info_string,
      Enum.sort(student_names),
      empty_garden(student_names)
    )
  end

  def to_plots(sills, students, garden) do
    sills |>
      String.split("\n") |>
      Enum.map(&assign_sill_plots_to_students(&1, students, garden)) |>
      combine_sills
  end

  def assign_sill_plots_to_students(sill_string, students, garden) do
    [students, sill_plots(sill_string)] |> Enum.zip |> Enum.into(garden)
  end

  def sill_plots(sill_string) do
    sill_string |>
      String.graphemes |>
      Enum.map(&to_plant/1) |>
      Enum.chunk(@plot_width)
  end

  def combine_sills([top, bottom]) do
    Map.merge(top, bottom, fn(_k, t, b) -> List.to_tuple(t ++ b) end)
  end

  def empty_garden(students), do: Map.new(students, &({&1, []}))

  @plants %{"G" => :grass, "C" => :clover, "R" => :radishes, "V" => :violets}
  def to_plant(code), do: Map.get(@plants, code)
end