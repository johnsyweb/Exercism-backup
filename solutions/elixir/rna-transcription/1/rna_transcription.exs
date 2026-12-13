defmodule RNATranscription do
  @doc """
  Transcribes a character list representing DNA nucleotides to RNA

  ## Examples

  iex> RNATranscription.to_rna('ACTG')
  'UGAC'
  """
  @spec to_rna([char]) :: [char]
  def to_rna([]), do: []
  def to_rna([h|t]), do: [transcribe(h) | to_rna(t)]

  @lookup %{?G => ?C, ?C => ?G, ?T => ?A, ?A => ?U}
  defp transcribe(nucleotide), do: Map.get(@lookup, nucleotide)
end