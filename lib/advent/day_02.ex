defmodule Advent.Day02 do
  @moduledoc """
  Day 02
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    input
    |> parse()
    |> route_distance()
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    input
    |> parse()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {color, _count} -> distance(color) end, :desc)
    |> Enum.flat_map(fn {color, count} -> List.duplicate(color, count) end)
    |> route_distance()
  end

  defp route_distance(colors) do
    colors
    |> Enum.reduce({0, 0}, fn color, {pos, dist} -> {color, dist + distance(pos, color)} end)
    |> elem(1)
  end

  defp distance(to), do: distance(0, to)

  defp distance(same, same), do: 6
  defp distance(from, to), do: rem(to - from + 6, 6)

  defp parse(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&parse_color/1)
  end

  # Use numbers as colors for easy distance calculation
  defp parse_color("r"), do: 0
  defp parse_color("o"), do: 1
  defp parse_color("y"), do: 2
  defp parse_color("g"), do: 3
  defp parse_color("b"), do: 4
  defp parse_color("v"), do: 5
end
