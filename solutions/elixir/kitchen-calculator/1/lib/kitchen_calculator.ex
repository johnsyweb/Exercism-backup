defmodule KitchenCalculator do
  @spec get_volume({:cup | :fluid_ounce | :milliliter | :tablespoon | :teaspoon, number}) :: number
  def get_volume({_unit, measure}), do: measure

  @spec to_milliliter({:cup | :fluid_ounce | :milliliter | :tablespoon | :teaspoon, number}
        ) :: {:milliliter, number}
  def to_milliliter({:cup, measure}), do: {:milliliter, 240 * measure}
  def to_milliliter({:fluid_ounce, measure}), do: {:milliliter, 30 * measure}
  def to_milliliter({:teaspoon, measure}), do: {:milliliter, 5 * measure}
  def to_milliliter({:tablespoon, measure}), do: {:milliliter, 15 * measure}
  def to_milliliter({:milliliter, measure}), do: {:milliliter, measure}

  @spec from_milliliter({:cup | :fluid_ounce | :milliliter | :tablespoon | :teaspoon}, number
  ) :: {:cup | :fluid_ounce | :milliliter | :tablespoon | :teaspoon, number}
  def from_milliliter({:milliliter, measure}, :cup), do: {:cup, measure / 240}
  def from_milliliter({:milliliter, measure}, :fluid_ounce), do: {:fluid_ounce, measure / 30}
  def from_milliliter({:milliliter, measure}, :teaspoon), do: {:teaspoon, measure / 5}
  def from_milliliter({:milliliter, measure}, :tablespoon), do: {:tablespoon, measure / 15}
  def from_milliliter(whatever, :milliliter), do: whatever

  @spec convert(
          {:cup, number}
          | {:fluid_ounce, number}
          | {:milliliter, number}
          | {:tablespoon, number}
          | {:teaspoon, number},
          :cup | :fluid_ounce | :milliliter | :tablespoon | :teaspoon
        ) :: {:cup | :fluid_ounce | :milliliter | :tablespoon | :teaspoon, number}
  def convert({from_unit, measure}, unit), do: to_milliliter({from_unit, measure}) |> from_milliliter(unit)
end
