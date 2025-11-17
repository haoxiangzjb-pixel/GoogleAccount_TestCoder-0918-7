defmodule ListReverser do
  @doc """
  Reverses a list using recursion
  """
  def reverse([]), do: []
  def reverse([head | tail]) do
    reverse(tail) ++ [head]
  end

  # Alternative implementation using an accumulator for better performance
  def reverse_acc(list), do: reverse_acc(list, [])
  defp reverse_acc([], acc), do: acc
  defp reverse_acc([head | tail], acc) do
    reverse_acc(tail, [head | acc])
  end
end