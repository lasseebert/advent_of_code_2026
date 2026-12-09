defmodule Advent.Day07 do
  @moduledoc """
  Day 07
  """

  @doc """
  Part 1
  """
  @spec part_1(String.t()) :: String.t()
  def part_1(input) do
    solve(input, "SHOVEL")
  end

  @doc """
  Part 2
  """
  @spec part_2(String.t()) :: integer
  def part_2(input) do
    solve(input, "X")
  end

  defp solve(input, name) do
    input
    |> parse()
    |> build_equations()
    |> eliminate()
    |> find_value(name)
    |> then(fn {x, y} -> "#{x},#{y}" end)
  end

  # Build linear equations from the clues
  #
  # E.g.
  #   %{"A" => 1, "B" => -1} = {2, 4}
  # means
  #   1 * A - 1 * B = {2, 4}
  defp build_equations(clues) do
    Enum.map(clues, fn {name, hint} ->
      case hint do
        # A = {x, y}
        {:is_at, coords} ->
          {%{name => 1}, coords}

        # A = (B + C) / 2
        {:is_between, {other_1, other_2}} ->
          {%{name => 2, other_1 => -1, other_2 => -1}, {0, 0}}

        # A = B + {dx, dy}
        {:is_from, {{dx, dy}, other}} ->
          {%{name => 1, other => -1}, {dx, dy}}
      end
    end)
  end

  # Use Gaussian elimination to reduce the system of equations as much as possible
  defp eliminate(equations) do
    equations
    |> Enum.reduce(MapSet.new(), fn {coeffs, _}, acc ->
      MapSet.union(acc, coeffs |> Map.keys() |> MapSet.new())
    end)
    |> Enum.reduce({equations, []}, fn name, {unused, pivots} ->
      unused
      |> Enum.filter(fn {coeffs, _} -> Map.get(coeffs, name, 0) != 0 end)
      |> Enum.sort_by(fn {coeffs, _} -> Enum.count(coeffs) end)
      |> List.first()
      |> case do
        nil ->
          {unused, pivots}

        pivot ->
          unused = unused |> List.delete(pivot) |> eliminate_with_pivot(name, pivot)
          pivots = eliminate_with_pivot(pivots, name, pivot)
          {unused, [pivot | pivots]}
      end
    end)
    |> then(fn {unused, pivots} -> Enum.reverse(pivots) ++ unused end)
  end

  # Eliminates a single variable from an equation using another equation (the pivot)
  #
  # E.g. if
  # * The pivot is 7A + 3B = {2, 4} and
  # * The equation is 5A + 2C = {1, 3} and
  # * We want to eliminate A
  #
  # We replace the equation with (5 * pivot) - (7 * equation) to eliminate A:
  #   (5 * (7A + 3B)) - (7 * (5A + 2C)) = (5 * {2, 4}) - (7 * {1, 3})
  #   (35A + 15B) - (35A + 14C) = {10, 20} - {7, 21}
  #   15B - 14C = {3, -1}
  defp eliminate_with_pivot(equations, name, {pivot_coeffs, {pivot_x, pivot_y}}) do
    p = Map.get(pivot_coeffs, name)

    Enum.map(equations, fn {coeffs, {x, y}} ->
      c = Map.get(coeffs, name, 0)

      if c != 0 do
        new_coeffs =
          Map.merge(
            mult_map(coeffs, p),
            mult_map(pivot_coeffs, -1 * c),
            fn _k, v1, v2 -> v1 + v2 end
          )
          |> Enum.reject(fn {_k, v} -> v == 0 end)
          |> Map.new()

        new_coords = {x * p - pivot_x * c, y * p - pivot_y * c}

        {new_coeffs, new_coords}
      else
        {coeffs, {x, y}}
      end
    end)
  end

  defp mult_map(map, factor) do
    Enum.into(map, %{}, fn {k, v} -> {k, v * factor} end)
  end

  # Get the reduced equation that only has the variable we want to solve for, and return its value
  #
  # E.g. if the equation is 4A = {8, 12}, then we return {2, 3} because A = {2, 3}
  defp find_value(equations, name) do
    equations
    |> Enum.find(fn {coeffs, _} -> Enum.count(coeffs) == 1 and Map.has_key?(coeffs, name) end)
    |> then(fn {%{^name => c}, {x, y}} -> {div(x, c), div(y, c)} end)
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

        [other_name_1, other_name_2] =
          rest
          |> String.split(" and ", trim: true, parts: 2)
          |> Enum.sort()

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
