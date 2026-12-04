defmodule Advent.Day04 do
  @moduledoc """
  Day 04
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    input
    |> parse()
    |> Enum.map(&find_min_pattern_length/1)
    |> Enum.sum()
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    input
    |> parse()
    |> List.flatten()
    |> find_min_pattern_length()
  end

  defp find_min_pattern_length(broken_barcode) do
    length = length(broken_barcode)

    # Try all lengths from 1 to the length of the barcode.
    #
    # For each length we re-arrange the barcode into chunks of that length.
    #
    # E.g. for rgvrgvrgvr and length 3 we re-arrange to
    #
    #   rrrr
    #   ggg
    #   vvv
    #
    # Which is still the same barcode, just read vertically instead of horizontally.
    #
    # Then we check if each row contains only one color. Unknowns act as jokers and can be ignored.
    1..length
    |> Enum.find(fn pattern_length ->
      broken_barcode
      |> Stream.chunk_every(pattern_length, pattern_length, Stream.cycle([:unknown]))
      |> Stream.zip()
      |> Enum.all?(fn chunk ->
        chunk
        |> Tuple.to_list()
        |> Stream.reject(&(&1 == :unknown))
        |> Enum.uniq()
        |> length() <= 1
      end)
    end)
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.split("\n", trim: true)
    |> Enum.map(&parse_barcode/1)
  end

  defp parse_barcode(barcode) do
    barcode
    |> String.graphemes()
    |> Enum.map(&parse_broken_barcode_char/1)
  end

  defp parse_broken_barcode_char("?"), do: :unknown
  defp parse_broken_barcode_char("r"), do: :red
  defp parse_broken_barcode_char("o"), do: :orange
  defp parse_broken_barcode_char("y"), do: :yellow
  defp parse_broken_barcode_char("g"), do: :green
  defp parse_broken_barcode_char("b"), do: :blue
  defp parse_broken_barcode_char("v"), do: :violet
end
