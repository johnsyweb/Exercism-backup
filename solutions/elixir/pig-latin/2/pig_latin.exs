defmodule PigLatin do
  @doc """
  Given a `phrase`, translate it a word at a time to Pig Latin.

  Words beginning with consonants should have the consonant moved to the end of
  the word, followed by "ay".

  Words beginning with vowels (aeiou) should have "ay" added to the end of the
  word.

  Some groups of letters are treated like consonants, including "ch", "qu",
  "squ", "th", "thr", and "sch".

  Some groups are treated like vowels, including "yt" and "xr".
  """
  @spec translate(phrase :: String.t()) :: String.t()
  def translate(phrase) do
    phrase |> String.split(" ")
           |> Enum.map(&translate_word/1)
           |> Enum.join(" ")
  end

  defp translate_word(<<head::binary-3, tail::binary>>) when head in ~w(sch thr) do
    "#{tail}#{head}ay"
  end

  defp translate_word(<<head::binary-2, tail::binary>>) when head in ~w(ch qu th) do
    "#{tail}#{head}ay"
  end

  defp translate_word(<<head::binary-2, tail::binary>>) when head in ~w(yt xr) do
    "#{head}#{tail}ay"
  end

  defp translate_word(<<head::binary-1, tail::binary>>) when head in ~w(a e i o u) do
    "#{head}#{tail}ay"
  end

  defp translate_word(<<head::binary-1, "qu", tail::binary>>) do
    "#{tail}#{head}quay"
  end

  defp translate_word(<<head::binary-1, tail::binary>>) do
    "#{tail}#{head}ay"
  end
end