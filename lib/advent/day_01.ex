defmodule Advent.Day01 do
  @moduledoc """
  Day 01
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    solve(input, :desc)
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    solve(input, :asc)
  end

  defp solve(input, sort_order) do
    input
    |> parse()
    |> Enum.group_by(& &1)
    |> Enum.map(fn {id, list} -> {id, length(list)} end)
    |> Enum.sort_by(fn {_id, count} -> count end, sort_order)
    |> Enum.take(3)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.reduce(&*/2)
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end
end
