defmodule ListOps do
  # Please don't use any external modules (especially List) in your
  # implementation. The point of this exercise is to create these basic functions
  # yourself.
  #
  # Note that `++` is a function from an external module (Kernel, which is
  # automatically imported) and so shouldn't be used either.

  @spec count(list) :: non_neg_integer
  def count([]), do: 0
  def count([_ | ls]), do: 1 + count(ls)

  @spec reverse(list) :: list
  def reverse([]), do: []
  def reverse([h|t]), do: do_reverse(t, [h])
  defp do_reverse([], acc), do: acc
  defp do_reverse([h|t], acc), do: do_reverse(t, [h|acc])


  @spec map(list, (any -> any)) :: list
  def map(l, f) do
    for x <- l, do: f.(x)
  end

  @spec filter(list, (any -> as_boolean(term))) :: list
  def filter(l, f) do
    for x <- l, f.(x), do: x
  end

  @type acc :: any
  @spec reduce(list, acc, ((any, acc) -> acc)) :: acc
  def reduce([], acc, _), do: acc
  def reduce([l|ls], acc, f) do
    f.(l, reduce(ls, acc, f))
  end

  @spec append(list, list) :: list
  def append(a, b), do: a |> reverse |> do_append(b)
  defp do_append([], acc), do: acc
  defp do_append([h|t], acc), do: do_append(t, [h|acc])

  @spec concat([[any]]) :: [any]
  def concat([]), do: []
  def concat(l), do: do_concat(l, []) |> reverse
  defp do_concat([], acc), do: acc
  defp do_concat([h|t], acc), do: do_concat(t, do_append(h, acc))
end