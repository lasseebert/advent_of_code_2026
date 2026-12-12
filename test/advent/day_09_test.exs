defmodule Advent.Day09Test do
  use Advent.Test.Case

  alias Advent.Day09

  @example_input_1 """
  ...#..
  ......
  F...F.
  L..7..
  ......
  ...#..
  """

  @example_input_2 """
  F-7
  |#|
  L-J
  """

  @example_input_3 """
  ..........
  .|.F..|...
  ..|....-..
  ...L.F-..J
  L...#...-.
  .....-...|
  ..7#L..|..
  |.........
  ..||..-.-.
  ..........
  """

  @puzzle_input File.read!("puzzle_inputs/day_09.txt")

  describe "part 1" do
    test "example 1" do
      assert Day09.part_1(@example_input_1) == 290_521
    end

    test "example 2" do
      assert Day09.part_1(@example_input_2) == 50_104
    end

    test "example 3" do
      assert Day09.part_1(@example_input_3) == 1_853_455
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day09.part_1(@puzzle_input) == 7_966_856_582
    end
  end

  describe "part 2" do
    test "example 1" do
      assert Day09.part_2(@example_input_1) == 662_985
    end

    test "example 3" do
      assert Day09.part_2(@example_input_3) == 2_663_193
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day09.part_2(@puzzle_input) == 8_632_973_240
    end
  end
end
