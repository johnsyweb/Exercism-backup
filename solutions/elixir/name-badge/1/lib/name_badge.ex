defmodule NameBadge do
  def print(id, name, department) do
    [
      id |> format_id,
      name,
      department |> format_department
    ] |> Enum.reject(&is_nil/1)
      |> Enum.join(" - ")
  end

  def format_id(nil), do: nil
  def format_id(id), do: "[#{id}]"

  def format_department(nil), do: "OWNER"
  def format_department(dept), do: dept |> String.upcase
end
