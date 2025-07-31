defmodule ScaleGenerator do
  @doc """
  Find the note for a given interval (`step`) in a `scale` after the `tonic`.

  "m": one semitone
  "M": two semitones (full tone)
  "A": augmented second (three semitones)

  Given the `tonic` "D" in the `scale` (C C# D D# E F F# G G# A A# B C), you
  should return the following notes for the given `step`:

  "m": D#
  "M": E
  "A": F
  """

  @step_to_semitones %{"m" => 1, "M" => 2, "A" => 3}
  @chromatic_scale ~w(C C# D D# E F F# G G# A A# B)
  @flat_chromatic_scale ~w(C Db D Eb E F Gb G Ab A Bb B)
  @spec step(scale :: list(String.t()), tonic :: String.t(), step :: String.t()) :: list(String.t())
  def step(scale, tonic, step) do
    {:ok, semitones} = Map.fetch(@step_to_semitones, step)
    scale |> Enum.concat(scale) |>
      Enum.chunk(semitones + 1, 1) |>
      Enum.find(&(hd(&1) == tonic)) |>
      Enum.at(semitones)
  end

  @doc """
  The chromatic scale is a musical scale with thirteen pitches, each a semitone
  (half-tone) above or below another.

  Notes with a sharp (#) are a semitone higher than the note below them, where
  the next letter note is a full tone except in the case of B and E, which have
  no sharps.

  Generate these notes, starting with the given `tonic` and wrapping back
  around to the note before it, ending with the tonic an octave higher than the
  original. If the `tonic` is lowercase, capitalize it.

  "C" should generate: ~w(C C# D D# E F F# G G# A A# B C)
  """
  @spec chromatic_scale(tonic :: String.t()) :: list(String.t())
  def chromatic_scale(tonic \\ "C") do
    do_scale(tonic, @chromatic_scale)
  end

  @doc """
  Sharp notes can also be considered the flat (b) note of the tone above them,
  so the notes can also be represented as:

  A Bb B C Db D Eb E F Gb G Ab

  Generate these notes, starting with the given `tonic` and wrapping back
  around to the note before it, ending with the tonic an octave higher than the
  original. If the `tonic` is lowercase, capitalize it.

  "C" should generate: ~w(C Db D Eb E F Gb G Ab A Bb B C)
  """
  @spec flat_chromatic_scale(tonic :: String.t()) :: list(String.t())
  def flat_chromatic_scale(tonic \\ "C") do
   do_scale(tonic, @flat_chromatic_scale)
  end

  @doc """
  Certain scales will require the use of the flat version, depending on the
  `tonic` (key) that begins them, which is C in the above examples.

  For any of the following tonics, use the flat chromatic scale:

  F Bb Eb Ab Db Gb d g c f bb eb

  For all others, use the regular chromatic scale.
  """
  @spec find_chromatic_scale(tonic :: String.t()) :: list(String.t())
  def find_chromatic_scale(tonic)
  when tonic in ~w/F Bb Eb Ab Db Gb d g c f bb eb/ do
    flat_chromatic_scale(tonic)
  end

  def find_chromatic_scale(tonic) do
    chromatic_scale(tonic)
  end

  @doc """
  The `pattern` string will let you know how many steps to make for the next
  note in the scale.

  For example, a C Major scale will receive the pattern "MMmMMMm", which
  indicates you will start with C, make a full step over C# to D, another over
  D# to E, then a semitone, stepping from E to F (again, E has no sharp). You
  can follow the rest of the pattern to get:

  C D E F G A B C
  """
  @spec scale(tonic :: String.t(), pattern :: String.t()) :: list(String.t())
  def scale(tonic, pattern) do
    tonic |> String.capitalize |>
      do_pattern(find_chromatic_scale(tonic), String.graphemes(pattern), []) |>
      Enum.reverse
  end

  defp do_pattern(tonic, _, [], result), do: [tonic | result]
  defp do_pattern(tonic, which_scale, [next | rest], result) do
    which_scale |> step(tonic, next) |>
      do_pattern(which_scale, rest, [tonic | result])
  end

  defp do_scale(tonic, list_of_pitches) do
    tonic |> String.capitalize |>
      do_scale(13, [], list_of_pitches) |>
      Enum.reverse
  end

  defp do_scale(_, 0, scale, _), do: scale
  defp do_scale(tonic, number_of_pitches, scale, pitches) do
    pitches |> step(tonic, "m") |>
      do_scale(number_of_pitches - 1, [tonic | scale], pitches)
  end

end