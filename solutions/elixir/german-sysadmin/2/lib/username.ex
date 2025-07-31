defmodule Username do
  def sanitize(~c""), do: ~c"" 
  def sanitize([first|rest]) when first in (?a..?z), do: [first|sanitize(rest)] 
  def sanitize([?_|rest]), do: [?_|sanitize(rest)]
  def sanitize([?ä|rest]), do: [?a, ?e|sanitize(rest)]
  def sanitize([?ö|rest]), do: [?o, ?e|sanitize(rest)]
  def sanitize([?ü|rest]), do: [?u, ?e|sanitize(rest)]
  def sanitize([?ß|rest]), do: [?s, ?s|sanitize(rest)]
  def sanitize([_|rest]), do: sanitize(rest)
end
