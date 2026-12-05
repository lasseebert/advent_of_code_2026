defmodule Advent.Day05 do
  @moduledoc """
  Day 05
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    input
    |> parse()
    |> find_numbers(3)
    |> Enum.sum()
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    input
    |> parse()
    |> find_numbers(:no_limit)
    |> Enum.sum()
  end

  defp find_numbers(instructions, rounds) do
    seen = MapSet.new([0])
    find_numbers(instructions, rounds, seen, seen)
  end

  defp find_numbers(_instructions, 0, all_numbers, _new_numbers), do: all_numbers

  defp find_numbers(instructions, rounds_left, all_numbers, new_numbers) do
    new_numbers =
      for number <- new_numbers,
          instruction <- instructions do
        {number, instruction}
      end
      |> Enum.flat_map(fn {number, instruction} ->
        new_number = apply_instruction(number, instruction)

        if new_number > 9999 or MapSet.member?(all_numbers, new_number) do
          []
        else
          [new_number]
        end
      end)
      |> MapSet.new()

    if Enum.any?(new_numbers) do
      new_rounds_left =
        case rounds_left do
          :no_limit -> :no_limit
          n when n > 0 -> n - 1
        end

      find_numbers(instructions, new_rounds_left, MapSet.union(all_numbers, new_numbers), new_numbers)
    else
      all_numbers
    end
  end

  defp apply_instruction(number, {:number, n}), do: number * 10 + n
  defp apply_instruction(number, {:multiply, n}), do: number * n
  defp apply_instruction(number, {:divide, n}), do: div(number, n)
  defp apply_instruction(number, {:convert, from, to}), do: replace_digit(number, from, to)
  defp apply_instruction(number, {:octal}), do: Integer.to_string(number, 8) |> String.to_integer()
  defp apply_instruction(number, {:backspace}), do: div(number, 10)

  defp replace_digit(number, from, to) do
    number
    |> Integer.to_string()
    |> String.replace(
      Integer.to_string(from),
      Integer.to_string(to)
    )
    |> String.to_integer()
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.split(" ", trim: true)
    |> Enum.map(&parse_instruction/1)
  end

  defp parse_instruction(instruction) do
    instruction =
      instruction
      |> String.trim_leading("[")
      |> String.trim_trailing("]")

    cond do
      String.match?(instruction, ~r/^\d+$/) ->
        {:number, String.to_integer(instruction)}

      String.match?(instruction, ~r/^\*\d+$/) ->
        {:multiply, String.to_integer(String.trim_leading(instruction, "*"))}

      String.match?(instruction, ~r/^\/\d+$/) ->
        {:divide, String.to_integer(String.trim_leading(instruction, "/"))}

      String.match?(instruction, ~r/^\d+->\d+$/) ->
        [from, to] = instruction |> String.split("->") |> Enum.map(&String.to_integer/1)
        {:convert, from, to}

      instruction == "oct" ->
        {:octal}

      instruction == "bksp" ->
        {:backspace}
    end
  end
end
