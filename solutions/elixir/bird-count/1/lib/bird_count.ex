defmodule BirdCount do
  def today([]), do: nil
  def today([birds|_rest_of_week]), do: birds

  def increment_day_count([]), do: [1]
  def increment_day_count([birds|rest_of_week]), do: [birds + 1|rest_of_week]

  def has_day_without_birds?([]), do: false
  def has_day_without_birds?([0|_rest_of_week]), do: true
  def has_day_without_birds?([_|rest_of_week]), do: has_day_without_birds?(rest_of_week)

  def total([]), do: 0
  def total([birds|rest_of_week]), do: birds + total(rest_of_week)

  def busy_days([]), do: 0
  def busy_days([birds|rest_of_week]) when birds >= 5, do: 1 + busy_days(rest_of_week)
  def busy_days([_birds|rest_of_week]), do: busy_days(rest_of_week)
end
