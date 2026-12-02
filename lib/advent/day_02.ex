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
    |> route_distance(:red)
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    input
    |> parse()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {color, _count} -> distance(:red, color) end, :desc)
    |> Enum.flat_map(fn {color, count} -> List.duplicate(color, count) end)
    |> route_distance(:red)
  end

  defp route_distance([], _position), do: 0

  defp route_distance([instruction | rest], position) do
    distance(position, instruction) + route_distance(rest, instruction)
  end

  defp distance(same, same), do: 6

  defp distance(from, to) do
    (index(to) - index(from) + 6) |> rem(6)
  end

  defp index(:red), do: 0
  defp index(:orange), do: 1
  defp index(:yellow), do: 2
  defp index(:green), do: 3
  defp index(:blue), do: 4
  defp index(:violet), do: 5

  defp parse(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&parse_color/1)
  end

  defp parse_color("r"), do: :red
  defp parse_color("o"), do: :orange
  defp parse_color("y"), do: :yellow
  defp parse_color("g"), do: :green
  defp parse_color("b"), do: :blue
  defp parse_color("v"), do: :violet
end
