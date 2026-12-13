defmodule NameBadge do
  def print(id, name, department) do
    [
      id |> format_id,
      name,
      department |> format_department
    ] |> Enum.reject(&is_nil/1)
      |> Enum.join(" - ")
  end

  defp format_id(id) do
    if id do
      "[#{id}]"
    end
  end

  defp format_department(dept) do
    if dept do
      dept |> String.upcase
    else
      "OWNER"
    end
  end
end
