defmodule Advent.Day06 do
  @moduledoc """
  Day 06
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: integer
  def part_1(input) do
    input
    |> parse()
    |> add_reversed_edges()
    |> build_grid()
    |> find_middle_node()
  end

  defp find_middle_node(grid) do
    size = grid |> Map.keys() |> Enum.map(fn {x, _y} -> x end) |> Enum.max() |> Kernel.+(1)
    middle = div(size, 2)
    Map.fetch!(grid, {middle, middle})
  end

  @doc """
  Part 2

  Solution: Build the grid as in part 1, then try all eight orientations until one fits.
  """
  @spec part_2(String.t(), map(), integer) :: String.t()
  def part_2(input, fixture, id) do
    input
    |> parse()
    |> add_reversed_edges()
    |> build_grid()
    |> apply_fixture(fixture)
    |> Enum.find(fn {_pos, node_id} -> node_id == id end)
    |> elem(0)
    |> Tuple.to_list()
    |> Enum.map(&Integer.to_string/1)
    |> Enum.join(",")
  end

  defp apply_fixture(grid, fixture) do
    for rotation <- 0..3, flip <- [false, true] do
      {rotation, flip}
    end
    |> Enum.find_value(fn {rotation, flip} ->
      fixed_grid = rotate_grid(grid, rotation)
      fixed_grid = if flip, do: flip_grid(fixed_grid), else: fixed_grid

      [{fix_id, fix_pos}] = Enum.take(fixture, 1)
      fixed_grid = align_fix_point(fixed_grid, fix_id, fix_pos)

      if valid_fixture?(fixed_grid, fixture) do
        fixed_grid
      end
    end)
  end

  defp rotate_grid(grid, 0), do: grid

  defp rotate_grid(grid, rotation) do
    grid
    |> Enum.into(%{}, fn {{x, y}, node_id} -> {{-y, x}, node_id} end)
    |> rotate_grid(rotation - 1)
  end

  defp flip_grid(grid) do
    grid
    |> Enum.into(%{}, fn {{x, y}, node_id} -> {{-x, y}, node_id} end)
  end

  defp align_fix_point(grid, fix_id, {x, y}) do
    {fix_x, fix_y} = Enum.find(grid, fn {_pos, node_id} -> node_id == fix_id end) |> elem(0)
    delta_x = x - fix_x
    delta_y = y - fix_y

    Enum.into(grid, %{}, fn {{gx, gy}, node_id} -> {{gx + delta_x, gy + delta_y}, node_id} end)
  end

  defp valid_fixture?(grid, fixture) do
    Enum.all?(fixture, fn {node_id, pos} ->
      Map.get(grid, pos) == node_id
    end)
  end

  defp add_reversed_edges(map) do
    Enum.reduce(map, map, fn {key, values}, acc ->
      Enum.reduce(values, acc, fn value, acc2 ->
        Map.update(acc2, value, [key], fn existing -> [key | existing] end)
      end)
    end)
  end

  defp build_grid(map) do
    size = :math.sqrt(Enum.count(map)) |> trunc()

    top_left = Enum.find(map, fn {_key, values} -> length(values) == 2 end) |> elem(0)
    second = map |> Map.fetch!(top_left) |> List.first()

    grid = %{
      {0, 0} => top_left,
      {1, 0} => second
    }

    fill_grid(grid, map, {2, 0}, size)
  end

  defp fill_grid(grid, map, {x, y}, size) when x >= size, do: fill_grid(grid, map, {0, y + 1}, size)
  defp fill_grid(grid, _map, {_x, y}, size) when y >= size, do: grid

  defp fill_grid(grid, map, {x, y} = pos, size) do
    first_row = y == 0

    last_node =
      case x do
        0 -> Map.fetch!(grid, {x, y - 1})
        x -> Map.fetch!(grid, {x - 1, y})
      end

    next_node =
      map
      |> Map.fetch!(last_node)
      |> Enum.reject(&in_grid?(grid, &1))
      |> Enum.filter(fn neighbor ->
        if first_row do
          map
          |> Map.fetch!(neighbor)
          |> Enum.reject(&in_grid?(grid, &1))
          |> length() <= 2
        else
          map
          |> Map.fetch!(neighbor)
          |> Enum.filter(&in_grid?(grid, &1))
          |> length()
          |> case do
            1 -> x == 0
            2 -> true
            _ -> false
          end
        end
      end)
      |> case do
        [next_node] -> next_node
      end

    grid = Map.put(grid, pos, next_node)
    fill_grid(grid, map, {x + 1, y}, size)
  end

  defp in_grid?(grid, node) do
    Enum.any?(grid, fn {_pos, n} -> n == node end)
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.split("\n", trim: true)
    |> Enum.into(%{}, fn line ->
      [key, values] = String.split(line, "-", parts: 2)
      values = String.split(values, ",", trim: true)
      {String.to_integer(key), Enum.map(values, &String.to_integer/1)}
    end)
  end
end
