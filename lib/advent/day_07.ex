defmodule Advent.Day07 do
  @moduledoc """
  Day 07
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: String.t()
  def part_1(input) do
    rules =
      input
      |> parse()
      |> Enum.group_by(fn {name, _} -> name end, fn {_, rule} -> rule end)

    map = %{}

    map
    |> ensure_location("SHOVEL", rules)
    |> Map.fetch!("SHOVEL")
    |> then(fn {x, y} -> "#{x},#{y}" end)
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

  defp ensure_location(map, name, rules) do
    case Map.fetch(map, name) do
      {:ok, _} ->
        map

      :error ->
        [rule] = Map.fetch!(rules, name)
        ensure_location_by_rule(map, name, rule, rules)
    end
  end

  defp ensure_location_by_rule(map, name, {:is_at, {x, y}}, _rules) do
    Map.put(map, name, {x, y})
  end

  defp ensure_location_by_rule(map, name, {:is_between, {other_name_1, other_name_2}}, rules) do
    map = ensure_location(map, other_name_1, rules)
    map = ensure_location(map, other_name_2, rules)

    {x1, y1} = Map.fetch!(map, other_name_1)
    {x2, y2} = Map.fetch!(map, other_name_2)

    x = div(x1 + x2, 2)
    y = div(y1 + y2, 2)

    Map.put(map, name, {x, y})
  end

  defp ensure_location_by_rule(map, name, {:is_from, {{dx, dy}, other_name}}, rules) do
    map = ensure_location(map, other_name, rules)
    {x, y} = Map.fetch!(map, other_name)

    Map.put(map, name, {x + dx, y + dy})
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.split("\n", trim: true)
    |> Enum.map(&parse_line/1)
  end

  defp parse_line(line) do
    cond do
      String.contains?(line, "is at") ->
        [name, coords] = String.split(line, " is at ", trim: true, parts: 2)
        {x, y} = parse_coords(coords)
        {name, {:is_at, {x, y}}}

      String.contains?(line, "is between") ->
        [name, rest] = String.split(line, " is between ", trim: true, parts: 2)
        [other_name_1, other_name_2] = String.split(rest, " and ", trim: true, parts: 2)
        {name, {:is_between, {other_name_1, other_name_2}}}

      String.contains?(line, "is") ->
        [name, rest] = String.split(line, " is ", trim: true, parts: 2)
        [vector, other_name] = String.split(rest, " from ", trim: true, parts: 2)
        {dx, dy} = parse_coords(vector)
        {name, {:is_from, {{dx, dy}, other_name}}}
    end
  end

  defp parse_coords(coords) do
    [x_str, y_str] = String.split(coords, ",", trim: true, parts: 2)
    {String.to_integer(x_str), String.to_integer(y_str)}
  end
end
