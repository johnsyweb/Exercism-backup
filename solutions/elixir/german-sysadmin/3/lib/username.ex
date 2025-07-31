defmodule Username do
  def sanitize([]), do: []
  def sanitize([first|rest]) do
    case first do
      ?ä -> ~c"ae"
      ?ö -> ~c"oe"
      ?ü -> ~c"ue"
      ?ß -> ~c"ss"
      ?_ -> [first]
      first when first in ?a..?z -> [first]
      _ -> ~c""
    end ++ sanitize(rest)
  end
end
