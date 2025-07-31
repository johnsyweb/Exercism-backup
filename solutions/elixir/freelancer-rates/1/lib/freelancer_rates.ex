defmodule FreelancerRates do
  def daily_rate(hourly_rate) do
    hourly_rate * 8.0
  end

  def apply_discount(before_discount, discount) do
    before_discount * (100.0 - discount) / 100.0
  end

  def billable_days_per_month, do: 22

  def monthly_rate(hourly_rate, discount) do
   billable_days_per_month() * daily_rate(hourly_rate)
    |> apply_discount(discount)
    |> ceil
  end

  def days_in_budget(budget, hourly_rate, discount) do
    (budget / (hourly_rate |> daily_rate |> apply_discount(discount)))
    |> Float.floor(1)
  end
end
