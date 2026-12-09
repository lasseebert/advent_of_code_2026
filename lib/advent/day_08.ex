defmodule Advent.Day08 do
  @moduledoc """
  Day 08
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: String.t()
  def part_1(input) do
    {seed, start, length} = parse(input)

    seed
    |> stream_password()
    |> Stream.drop(start - 1)
    |> Enum.take(length)
    |> Enum.join()
  end

  defp stream_password(seed) do
    [seed]
    |> Stream.concat(
      Stream.unfold({seed, 1}, fn {input, n} ->
        new_chars =
          input
          |> String.slice(n - 1, n)
          |> String.reverse()

        {new_chars, {input <> new_chars, n + 1}}
      end)
    )
    |> Stream.flat_map(&String.graphemes/1)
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
    [seed_line, start_line, length_line] =
      input
      |> String.trim()
      |> String.split("\n", trim: true)

    seed = String.split(seed_line, ": ", trim: true) |> List.last()
    start = String.split(start_line, ": ", trim: true) |> List.last() |> String.to_integer()
    length = String.split(length_line, ": ", trim: true) |> List.last() |> String.to_integer()

    {seed, start, length}
  end
end
