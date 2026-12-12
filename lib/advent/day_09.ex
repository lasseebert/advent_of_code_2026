defmodule Advent.Day09 do
  @moduledoc """
  Day 09
  """

  defmodule Graph do
    defstruct(
      vertices: MapSet.new(),
      required_edges: %{},
      undecided_edges: %{},
      path_endpoints: %{},
      cycle_count: 0
    )


    def new() do
      %Graph{}
    end

    def solved?(%Graph{} = graph) do
      graph.cycle_count == 1 and Enum.count(graph.path_endpoints) == 0
    end

    def cycles?(%Graph{} = graph) do
      graph.cycle_count > 0
    end

    def vertices(%Graph{} = graph) do
      graph.vertices
    end

    def required_edges(%Graph{} = graph, vertex) do
      Map.get(graph.required_edges, vertex, MapSet.new())
    end

    def undecided_edges(%Graph{} = graph) do
      graph.undecided_edges
      |> Enum.flat_map(fn {from, to_set} ->
        Enum.map(to_set, fn to -> {from, to} end)
      end)
    end

    def undecided_edges(%Graph{} = graph, vertex) do
      Map.get(graph.undecided_edges, vertex, MapSet.new())
    end

    def add_vertex(%Graph{} = graph, id) do
      %Graph{
        graph | 
          vertices: MapSet.put(graph.vertices, id),
          path_endpoints: Map.put(graph.path_endpoints, id, id)
      }
    end

    def has_vertex?(%Graph{} = graph, id) do
      MapSet.member?(graph.vertices, id)
    end

    def add_required_edge(%Graph{} = graph, from, to) do
      from_to_exists = graph.required_edges |> Map.get(from, MapSet.new()) |> MapSet.member?(to)
      to_from_exists = graph.required_edges |> Map.get(to, MapSet.new()) |> MapSet.member?(from)

      if from_to_exists and to_from_exists do
        graph
      else
        required_edges =
          graph.required_edges
          |> Map.update(from, MapSet.new([to]), fn set -> MapSet.put(set, to) end)
          |> Map.update(to, MapSet.new([from]), fn set -> MapSet.put(set, from) end)

        undecided_edges =
          graph.undecided_edges
          |> Map.update(from, MapSet.new(), fn set -> MapSet.delete(set, to) end)
          |> Map.update(to, MapSet.new(), fn set -> MapSet.delete(set, from) end)

        endpoint_from = Map.fetch!(graph.path_endpoints, from)
        endpoint_to = Map.fetch!(graph.path_endpoints, to)

        {cycle_count, path_endpoints} =
          if endpoint_from == to do
            {
              graph.cycle_count + 1,
              graph.path_endpoints
              |> Map.delete(from)
              |> Map.delete(to)
            }
          else
            {
              graph.cycle_count,
                graph.path_endpoints
                |> Map.delete(from)
                |> Map.delete(to)
                |> Map.put(endpoint_from, endpoint_to)
                |> Map.put(endpoint_to, endpoint_from)
            }
          end

        %Graph{
          graph |
            required_edges: required_edges,
            undecided_edges: undecided_edges,
            path_endpoints: path_endpoints,
            cycle_count: cycle_count,
        }
      end
    end

    def add_undecided_edge(%Graph{} = graph, from, to) do
      case {
        graph.required_edges |> Map.get(from, MapSet.new()) |> MapSet.member?(to),
        graph.required_edges |> Map.get(to, MapSet.new()) |> MapSet.member?(from)
      } do
        {true, true} ->
          graph

        {false, false} ->
          undecided_edges =
            graph.undecided_edges
            |> Map.update(from, MapSet.new([to]), fn set -> MapSet.put(set, to) end)
            |> Map.update(to, MapSet.new([from]), fn set -> MapSet.put(set, from) end)

          %Graph{graph | undecided_edges: undecided_edges}
      end
    end

    def delete_edge(%Graph{} = graph, from, to) do
      undecided_edges =
        graph.undecided_edges
        |> Map.update!(from, fn set -> MapSet.delete(set, to) end)
        |> Map.update!(to, fn set -> MapSet.delete(set, from) end)

      %Graph{graph | undecided_edges: undecided_edges}
    end
  end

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
    map = parse(input)

    map
    |> copy_map_to_graph(Graph.new())
    |> propagate_all()
    |> solve!()
    |> copy_graph_to_map(map)
    |> debug_print_map()
    |> calc_print_time()
  end

  defp solve!(graph) do
    {:ok, graph} = solve(graph)
    graph
  end

  defp solve(graph) do
    cond do
      Graph.solved?(graph) ->
        {:ok, graph}

      Graph.cycles?(graph) ->
        :error

      true ->
        {from, to} = select_undecided_edge(graph)

        IO.inspect({Enum.count(graph.path_endpoints), from, to}, label: "Trying edge")

        graph_a = Graph.add_required_edge(graph, from, to)
        graph_b = Graph.delete_edge(graph, from, to)

        with {:ok, graph_a} <- propagate(graph_a, [from, to], []),
             {:ok, graph_a} <- solve(graph_a) do
          {:ok, graph_a}
        else
          :error ->
            with {:ok, graph_b} <- propagate(graph_b, [from, to], []),
                 {:ok, graph_b} <- solve(graph_b) do
              {:ok, graph_b}
            else
              :error ->
                :error
            end
        end
    end
  end

  defp select_undecided_edge(graph) do
    graph |> Graph.undecided_edges() |> Enum.min()
  end

  defp propagate_all(graph) do
    worklist = graph |> Graph.vertices() |> Enum.to_list()
    {:ok, graph} = propagate(graph, worklist, [])
    graph
  end

  def propagate(graph, [], []), do: {:ok, graph}
  def propagate(graph, [], next_worklist), do: propagate(graph, Enum.uniq(next_worklist), [])
  def propagate(graph, [pos | rest], next_worklist) do
    required_edges = Graph.required_edges(graph, pos)
    undecided_edges = Graph.undecided_edges(graph, pos)

    case {Enum.count(required_edges), Enum.count(undecided_edges)} do
      {2, 0} ->
        propagate(graph, rest, next_worklist)

      {2, _} ->
        graph = Enum.reduce(undecided_edges, graph, fn other_pos, graph ->
          Graph.delete_edge(graph, pos, other_pos)
        end)

        new_work = Enum.to_list(required_edges) ++ Enum.to_list(undecided_edges)
        propagate(graph, rest, new_work ++ next_worklist)

      {r, u} when r + u == 2 ->
        Enum.reduce_while(undecided_edges, {:ok, graph}, fn other_pos, {:ok, graph} ->
          if Graph.required_edges(graph, other_pos) |> Enum.count() == 2 do
            {:halt, :error}
          else
            {:cont, {:ok, Graph.add_required_edge(graph, pos, other_pos)}}
          end
        end)
        |> case do
          {:ok, graph} ->
            new_work = Enum.to_list(required_edges) ++ Enum.to_list(undecided_edges)
            propagate(graph, rest, new_work ++ next_worklist)

          :error ->
            :error
        end

      {r, u} when r > 2 or r + u < 2 ->
        :error

      _ ->
        propagate(graph, rest, next_worklist)
    end
  end

  defp copy_map_to_graph(map, graph) do
    graph =
      map
      |> Enum.filter(fn {_pos, tile} -> tile != @blocked end)
      |> Enum.reduce(graph, fn {pos, _tile}, graph ->
        Graph.add_vertex(graph, pos)
      end)

    map
    |> Enum.reduce(graph, fn {pos, tile}, graph ->
      [{0, -1}, {1, 0}, {0, 1}, {-1, 0}]
      |> Enum.zip(Tuple.to_list(tile))
      |> Enum.reduce(graph, fn {delta, value}, graph ->
        other_pos = add(pos, delta)
        if Graph.has_vertex?(graph, other_pos) do
          case value do
            0 -> graph
            1 -> Graph.add_required_edge(graph, pos, other_pos)
            nil -> Graph.add_undecided_edge(graph, pos, other_pos)
          end
        else
          graph
        end
      end)
    end)
  end

  defp copy_graph_to_map(graph, map) do
    graph
    |> Graph.vertices()
    |> Enum.reduce(map, fn pos, map ->
      required_edges = Graph.required_edges(graph, pos)
      undecided_edges = Graph.undecided_edges(graph, pos)

      tile =
        [{0, -1}, {1, 0}, {0, 1}, {-1, 0}]
        |> Enum.map(fn delta ->
          other_pos = add(pos, delta)
          cond do
            MapSet.member?(required_edges, other_pos) -> 1
            MapSet.member?(undecided_edges, other_pos) -> nil
            true -> 0
          end
        end)
        |> List.to_tuple()

      Map.put(map, pos, tile)
    end)
  end

  defp add({x1, y1}, {x2, y2}) do
    {x1 + x2, y1 + y2}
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

  defp debug_print_map(map) do
    map
    |> Enum.map(fn {{x, y}, tile} -> {y, x, tile} end)
    |> Enum.group_by(fn {y, _x, _tile} -> y end)
    |> Enum.sort_by(fn {y, _list} -> y end)
    |> Enum.map(fn {_y, list} ->
      list
      |> Enum.sort_by(fn {_y, x, _tile} -> x end)
      |> Enum.map(fn {_y, _x, tile} ->
        case tile do
          @blocked -> "#"
          @up_right -> "L"
          @up_down -> "|"
          @up_left -> "J"
          @right_down -> "F"
          @right_left -> "-"
          @down_left -> "7"
          _ -> "."
        end
      end)
      |> Enum.join()
    end)
    |> Enum.join("\n")
    |> IO.puts()

    map
  end
end
