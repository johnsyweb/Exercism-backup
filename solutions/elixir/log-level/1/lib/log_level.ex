defmodule LogLevel do
  def to_label(level, legacy?) when level == 0 and not legacy?, do: :trace
  def to_label(level, _legacy?) when level == 1, do: :debug
  def to_label(level, _legacy?) when level == 2, do: :info
  def to_label(level, _legacy?) when level == 3, do: :warning
  def to_label(level, _legacy?) when level == 4, do: :error
  def to_label(level, legacy?) when level == 5 and not legacy?, do: :fatal
  def to_label(_level, _legacy?), do: :unknown

  def alert_recipient(level, legacy?) do
    label = to_label(level, legacy?)

    cond do
      label in [:error, :fatal] -> :ops
      label == :unknown and legacy? -> :dev1
      label == :unknown -> :dev2
      true -> false
    end
  end
end
