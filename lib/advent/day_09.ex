defmodule Advent.Day09 do
  @moduledoc """
  Day 09
  """

  @up_right {1, 1, 0, 0}
  @up_down {1, 0, 1, 0}
  @up_left {1, 0, 0, 1}
  @right_down {0, 1, 1, 0}
  @right_left {0, 1, 0, 1}
  @down_left {0, 0, 1, 1}
  @blocked {0, 0, 0, 0}
  @unknown {nil, nil, nil, nil}

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    input
    |> parse()
    |> add_missing_traces()
    |> calc_print_time()
  end

  defp add_missing_traces(map) do
    worklist =
      map
      |> Enum.filter(fn {_pos, tile} -> tile == @unknown end)
      |> Enum.map(fn {pos, _tile} -> pos end)

    add_missing_traces(map, worklist, [])
  end

  defp add_missing_traces(map, [], []), do: map

  defp add_missing_traces(map, [], next_worklist) do
    next_worklist =
      next_worklist
      |> Enum.uniq()
      |> Enum.filter(fn pos -> Map.get(map, pos) == @unknown end)

    add_missing_traces(map, next_worklist, [])
  end

  defp add_missing_traces(map, [{x, y} | rest], next_worklist) do
    {
      Map.get(map, {x, y - 1}, @blocked) |> elem(2),
      Map.get(map, {x + 1, y}, @blocked) |> elem(3),
      Map.get(map, {x, y + 1}, @blocked) |> elem(0),
      Map.get(map, {x - 1, y}, @blocked) |> elem(1)
    }
    |> normalize_tile
    |> case do
      @unknown ->
        add_missing_traces(map, rest, next_worklist)

      tile ->
        map = Map.put(map, {x, y}, tile)

        next_worklist = [
          {x, y - 1},
          {x + 1, y},
          {x, y + 1},
          {x - 1, y}
          | next_worklist
        ]

        add_missing_traces(map, rest, next_worklist)
    end
  end

  defp normalize_tile({a, b, c, d}) do
    list = [a, b, c, d]

    list
    |> Enum.frequencies()
    |> case do
      %{0 => 2} -> Enum.map(list, fn x -> if x == 0, do: 0, else: 1 end) |> List.to_tuple()
      %{1 => 2} -> Enum.map(list, fn x -> if x == 1, do: 1, else: 0 end) |> List.to_tuple()
      _ -> @unknown
    end
  end

  defp calc_print_time(map) do
    map
    |> Enum.map(fn {pos, tile} ->
      base_print_time(tile) * position_factor(pos)
    end)
    |> Enum.sum()
  end

  defp base_print_time(@up_right), do: 11
  defp base_print_time(@up_down), do: 2
  defp base_print_time(@up_left), do: 13
  defp base_print_time(@right_down), do: 5
  defp base_print_time(@right_left), do: 3
  defp base_print_time(@down_left), do: 7
  defp base_print_time(_), do: 0

  defp position_factor({x, y}), do: 1 + 1000 * x + y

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
    |> String.split("\n", trim: true)
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {line, y}, acc ->
      line
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.reduce(acc, fn {char, x}, acc ->
        tile =
          case char do
            "#" -> @blocked
            "." -> @unknown
            "L" -> @up_right
            "|" -> @up_down
            "J" -> @up_left
            "F" -> @right_down
            "-" -> @right_left
            "7" -> @down_left
          end

        Map.put(acc, {x, y}, tile)
      end)
    end)
  end
end
