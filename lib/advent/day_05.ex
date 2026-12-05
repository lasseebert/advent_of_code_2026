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

  defp find_numbers(instructions, rounds_left, all_numbers, work_list) do
    # Apply all instructions on all numbers found in the last round
    new_numbers =
      for(number <- work_list, instruction <- instructions, do: {number, instruction})
      |> Enum.reduce(MapSet.new(), fn {number, instruction}, acc ->
        new_number = apply_instruction(number, instruction)

        if new_number > 9999 or MapSet.member?(all_numbers, new_number) do
          acc
        else
          MapSet.put(acc, new_number)
        end
      end)

    if Enum.any?(new_numbers) do
      # Go to next round
      new_rounds_left =
        case rounds_left do
          :no_limit -> :no_limit
          n when n > 0 -> n - 1
        end

      find_numbers(instructions, new_rounds_left, MapSet.union(all_numbers, new_numbers), new_numbers)
    else
      # No new numbers - terminate
      all_numbers
    end
  end

  defp parse(input) do
    input
    |> tokenize()
    |> parse([])
  end

  defp tokenize(input), do: tokenize(input, [])
  defp tokenize("", tokens), do: Enum.reverse(tokens)
  defp tokenize(<<"[", rest::binary>>, acc), do: tokenize(rest, [:begin | acc])
  defp tokenize(<<"]", rest::binary>>, acc), do: tokenize(rest, [:end | acc])
  defp tokenize(<<"*", rest::binary>>, acc), do: tokenize(rest, [:* | acc])
  defp tokenize(<<"/", rest::binary>>, acc), do: tokenize(rest, [:/ | acc])
  defp tokenize(<<"->", rest::binary>>, acc), do: tokenize(rest, [:arrow | acc])
  defp tokenize(<<"oct", rest::binary>>, acc), do: tokenize(rest, [:oct | acc])
  defp tokenize(<<"bksp", rest::binary>>, acc), do: tokenize(rest, [:bksp | acc])

  # Ignore whitespace
  defp tokenize(<<c, rest::binary>>, acc) when c in [?\s, ?\n], do: tokenize(rest, acc)

  # Integers
  defp tokenize(<<c, _::binary>> = input, acc) when c in ?0..?9 do
    {number, rest} = Integer.parse(input)
    tokenize(rest, [{:num, number} | acc])
  end

  defp parse([], instructions), do: Enum.reverse(instructions)

  defp parse([:begin, {:num, n}, :end | input], acc), do: parse(input, [{:number, n} | acc])
  defp parse([:begin, :/, {:num, n}, :end | input], acc), do: parse(input, [{:divide, n} | acc])
  defp parse([:begin, :*, {:num, n}, :end | input], acc), do: parse(input, [{:multiply, n} | acc])
  defp parse([:begin, :oct, :end | input], acc), do: parse(input, [:octal | acc])
  defp parse([:begin, :bksp, :end | input], acc), do: parse(input, [:backspace | acc])

  defp parse([:begin, {:num, from}, :arrow, {:num, to}, :end | input], acc),
    do: parse(input, [{:convert, from, to} | acc])

  defp apply_instruction(number, {:number, n}), do: number * 10 + n
  defp apply_instruction(number, {:multiply, n}), do: number * n
  defp apply_instruction(number, {:divide, n}), do: div(number, n)
  defp apply_instruction(number, {:convert, from, to}), do: replace_digit(number, from, to)
  defp apply_instruction(number, :octal), do: Integer.to_string(number, 8) |> String.to_integer()
  defp apply_instruction(number, :backspace), do: div(number, 10)

  defp replace_digit(number, from, to) do
    number
    |> Integer.to_string()
    |> String.replace(
      Integer.to_string(from),
      Integer.to_string(to)
    )
    |> String.to_integer()
  end
end
