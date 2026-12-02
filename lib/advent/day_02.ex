defmodule Advent.Day02 do
  @moduledoc """
  Day 02
  """

  @route [:red, :orange, :yellow, :green, :blue, :violet]
  @route_length length(@route)

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    program = input |> parse()

    measure_distance(program, :red)
  end

  defp measure_distance([], _position), do: 0
  defp measure_distance([instruction | rest], position) do
    {distance, new_position} = move(instruction, position)
    distance + measure_distance(rest, new_position)
  end

  defp move(instruction, position) do
    @route
    |> Stream.cycle()
    |> Stream.drop_while(&(&1 != position))
    |> Stream.with_index()
    |> Enum.find(fn {color, _index} -> color == instruction end)
    |> case do
      {color, 0} -> {@route_length, color}
      {color, index} -> {index, color}
    end
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    input
    |> parse()

    0
  end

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
