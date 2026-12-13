defmodule BoutiqueInventory do
  def sort_by_price(inventory) do
    Enum.sort_by(inventory, fn item -> Map.get(item, :price) end)
  end

  def with_missing_price(inventory) do
    Enum.filter(inventory, fn item -> Map.get(item, :price) == nil end)
  end

  def update_names(inventory, old_word, new_word) do
    Enum.map(
      inventory,
      fn item ->
        Map.update!(item, :name, fn name -> String.replace(name, old_word, new_word) end)
      end
    )
  end

  def increase_quantity(item, count) do
    Map.update(item, :quantity_by_size, %{}, fn qbs ->
      Enum.map(qbs, fn {size, qty} -> {size, qty + count} end)
      |> Map.new()
    end)
  end

  def total_quantity(item) do
    Map.get(item, :quantity_by_size, 0)
    |> Enum.map(fn {_size, qty} -> qty end)
    |> Enum.sum()
  end
end
