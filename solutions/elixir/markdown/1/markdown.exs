defmodule Markdown do
  @doc """
    Parses a given string with Markdown syntax and returns the associated HTML
    for that string.

    ## Examples

    iex> Markdown.parse("This is a paragraph")
    "<p>This is a paragraph</p>"

    iex> Markdown.parse("#Header!\n* __Bold Item__\n* _Italic Item_")
    "<h1>Header!</h1><ul><li><em>Bold Item</em></li><li><i>Italic Item</i></li></ul>"
  """
  @spec parse(String.t) :: String.t
  def parse(markdown) do
    markdown |>
      String.split("\n") |>
      Enum.map_join(&process/1) |>
      wrap_lists
  end

  defp process(text) do
    case String.at(text, 0) do
      "#" -> text |> parse_header_md_level |> enclose_with_header_tag
      "*" -> parse_list_md_level(text)
      _other -> text |> String.split |> enclose_with_tags("p")
    end
  end

  defp parse_header_md_level(header_text) do
    [header | text] = String.split(header_text)
    {
      header |> String.length |> Integer.to_string,
      text |> Enum.join(" ")
    }
  end

  defp parse_list_md_level(list_text) do
    list_text |>
      String.trim_leading("* ") |>
      String.split |>
      enclose_with_tags("li")
  end

  defp enclose_with_tags(text, tag) do
    "<#{tag}>#{join_words_with_tags(text)}</#{tag}>"
  end

  defp enclose_with_header_tag({level, text}) do
    "<h#{level}>#{text}</h#{level}>"
  end

  defp join_words_with_tags(text) do
    Enum.map_join(text, " ", &replace_md_with_tag/1)
  end

  defp replace_md_with_tag(word) do
    word |> replace_prefix_md |> replace_suffix_md
  end

  defp replace_prefix_md(word) do
    word |>
      String.replace(~r/^__/, "<strong>", global: false) |>
      String.replace(~r/^_/, "<em>", global: false)
  end

  defp replace_suffix_md(word) do
    word |>
      String.replace(~r/__$/, "</strong>", global: false) |>
      String.replace(~r/_$/, "</em>", global: false)
  end

  defp wrap_lists(line) do
    line |>
      String.replace("<li>", "<ul><li>", global: false) |>
      String.replace_suffix("</li>", "</li></ul>")
  end
end