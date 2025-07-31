defmodule Meetup do
  @moduledoc """
  Calculate meetup dates.
  """

  @type weekday ::
      :monday | :tuesday | :wednesday
    | :thursday | :friday | :saturday | :sunday

  @type schedule :: :first | :second | :third | :fourth | :last | :teenth

  @day_numbers %{
    monday: 1,
    tuesday: 2,
    wednesday: 3,
    thursday: 4,
    friday: 5,
    saturday: 6,
    sunday: 7,
  }

  @candidates %{first: 1, second: 8, third: 15, fourth: 22, teenth: 13}
  @last_candidates %{
    1 => 25,          3 => 25, 4 => 24, 5 => 25, 6 => 24,
    7 => 25, 8 => 25, 9 => 24, 10 => 25, 11 => 24, 12 => 24,
  }


  @doc """
  Calculate a meetup date.

  The schedule is in which week (1..4, last or "teenth") the meetup date should
  fall.
  """
  @spec meetup(pos_integer, pos_integer, weekday, schedule) :: :calendar.date
  def meetup(year, month, weekday, schedule) do
    do_meetup(year, month, to_day_number(weekday), first_candidate_for(schedule, month, year))
  end

  defp first_candidate_for(:last, 2, year) do
    {:ok, date} = Date.new(year, 2, 28)
    if Date.leap_year?(date) do
      23
    else
      22
    end
  end

  defp first_candidate_for(:last, month, _) do
    {:ok, candidate} = Map.fetch(@last_candidates, month)
    candidate
  end

  defp first_candidate_for(schedule, _, _) do
    {:ok, candidate} = Map.fetch(@candidates, schedule)
    candidate
  end

  defp to_day_number(weekday) do
    {:ok, day_number} = Map.fetch(@day_numbers, weekday)
    day_number
  end

  defp do_meetup(year, month, day_number, candidate) do
    {:ok, date} = Date.new(year, month, candidate)
    if day_number == Date.day_of_week(date) do
      {date.year, date.month, date.day}
    else
      do_meetup(year, month, day_number, candidate + 1)
    end
  end
end