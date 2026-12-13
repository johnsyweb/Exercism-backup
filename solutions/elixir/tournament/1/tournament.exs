defmodule Tournament do
  @doc """
  Given `input` lines representing two teams and whether the first of them won,
  lost, or reached a draw, separated by semicolons, calculate the statistics
  for each team's number of games played, won, drawn, lost, and total points
  for the season, and return a nicely-formatted string table.

  A win earns a team 3 points, a draw earns 1 point, and a loss earns nothing.

  Order the outcome by most total points for the season, and settle ties by
  listing the teams in alphabetical order.
  """

  def match_result(results, [home, away, "draw"]) do
    results |> draw(home) |> draw(away)
  end

  def match_result(results, [home, away, "loss"]) do
    results |> win(away) |> loss(home)
  end

  def match_result(results, [home, away, "win"]) do
    results |> win(home) |> loss(away)
  end

  def match_result(results, _) do
    results
  end

  def win(results, team) do
    results |> Map.update(team,
      %{draw: 0, loss: 0, win: 1},
      fn(outcome) -> %{outcome | win: outcome[:win] + 1} end)
  end

  def loss(results, team) do
    results |> Map.update(team,
      %{draw: 0, loss: 1, win: 0},
      fn(outcome) -> %{outcome | loss: outcome[:loss] + 1} end)
  end

  def draw(results, team) do
    results |> Map.update(team,
      %{draw: 1, loss: 0, win: 0},
      fn(outcome) -> %{outcome | draw: outcome.draw + 1} end)
  end

  def parse(results, []) do
    results
  end

  def parse(results, [line | rest]) do
    results |> match_result(String.split(line, ";"))
      |> parse(rest)
  end

  def count_matcbes(results) do
    results |> Enum.map(
      fn ({name, outcome}) ->
        {name, outcome |> Map.put(:played, outcome.win + outcome.loss + outcome.draw)}
      end
    )
  end

  def count_points(results) do
    results |> Enum.map(
      fn ({name, outcome}) ->
        {name, outcome |> Map.put(:points, 3 * outcome.win + outcome.draw)}
      end
    )
  end

  def flatten(results) do
    results |> Enum.map(
      fn ({name, outcome}) ->
        outcome |> Map.put(:name, name)
      end
    )
  end

  def format_team(t) do
    [
      t.name |> String.pad_trailing(30),
      t.played |> to_string |> String.pad_leading(2),
      t.win |> to_string |> String.pad_leading(2),
      t.draw |> to_string |> String.pad_leading(2),
      t.loss |> to_string |> String.pad_leading(2),
      t.points |> to_string |> String.pad_leading(2),
    ] |> Enum.join(" | ")
  end

  def format(results) do
    results |> Enum.map(&format_team/1)
  end

  def sort_results(l, r) do
    l.points > r.points or (l.points == r.points and l.name < r.name)
  end

  @spec tally(input :: list(String.t())) :: String.t()
  def tally(input) do
    %{} |> parse(input)
        |> count_matcbes
        |> count_points
        |> flatten
        |> Enum.sort(&sort_results/2)
        |> List.insert_at(0, %{name: "Team", played: "MP", win: "W", loss: "L", draw: "D", points: "P"})
        |> format
        |> Enum.join("\n")
  end
end