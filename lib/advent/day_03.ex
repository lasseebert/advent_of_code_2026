defmodule Advent.Day03 do
  @moduledoc """
  Day 03
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    input
    |> parse()
    |> find_squares_part_1()
    |> length()
  end

  defp find_squares_part_1(map) do
    max_x = map |> Enum.map(fn {x, _y} -> x end) |> Enum.max()
    max_y = map |> Enum.map(fn {_x, y} -> y end) |> Enum.max()

    Enum.flat_map(map, fn upper_left -> find_squares_from_cornor_part_1(upper_left, map, max_x, max_y) end)
  end

  defp find_squares_from_cornor_part_1({x, y}, map, max_x, max_y) do
    min_square_size = 2
    max_square_size = min(max_x - x, max_y - y) + 1

    if max_square_size < min_square_size do
      []
    else
      Enum.flat_map(min_square_size..max_square_size, fn size ->
        [
          {x + size - 1, y},
          {x, y + size - 1},
          {x + size - 1, y + size - 1}
        ]
        |> Enum.all?(fn pos -> MapSet.member?(map, pos) end)
        |> case do
          true -> [{x, y, size}]
          false -> []
        end
      end)
    end
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    input
    |> parse()
    |> find_squares_part_2()
    |> length()
  end

  defp find_squares_part_2(map) do
    max_x = map |> Enum.map(fn {x, _y} -> x end) |> Enum.max()
    max_y = map |> Enum.map(fn {_x, y} -> y end) |> Enum.max()

    Enum.flat_map(map, fn upper_left -> find_squares_from_cornor_part_2(upper_left, map, max_x, max_y) end)
  end

  defp find_squares_from_cornor_part_2({x, y}, map, max_x, max_y) do
    if x == max_x or y == max_y do
      []
    else
      # The delta is to the top-right corner. The lower left is rotated 90
      # degrees, and the lower right is applying both previous vectors.
      #
      # Note that this could be optimized by combining x and y for a maximum search space.

      max_delta_x = max_x - x
      max_delta_y = max_y - y

      for delta_x <- 1..max_delta_x,
          delta_y <- 0..max_delta_y,
          x - delta_y >= 0 and x + delta_x <= max_x and y + delta_x + delta_y <= max_y do
        [
          {x + delta_x, y + delta_y},
          {x - delta_y, y + delta_x},
          {x + delta_x - delta_y, y + delta_x + delta_y}
        ]
      end
      |> Enum.flat_map(fn other_corners ->
        other_corners
        |> Enum.all?(fn pos -> MapSet.member?(map, pos) end)
        |> case do
          true -> [{x, y, hd(other_corners)}]
          false -> []
        end
      end)
    end
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.split("\n", trim: true)
    |> Enum.with_index()
    |> Enum.reduce(MapSet.new(), fn {line, y}, acc ->
      line
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.reduce(acc, fn {char, x}, acc ->
        case char do
          "#" -> MapSet.put(acc, {x, y})
          "." -> acc
        end
      end)
    end)
  end
end
