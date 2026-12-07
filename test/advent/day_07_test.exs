defmodule Advent.Day07Test do
  use Advent.Test.Case

  alias Advent.Day07

  @example_input """
  A is at 10606,13707
  B is +17,-161 from A
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
  """

  @puzzle_input File.read!("puzzle_inputs/day_07.txt")

  describe "part 1" do
    test "example" do
      assert Day07.part_1(@example_input) == "10185,13797"
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day07.part_1(@puzzle_input) == "15286,14726"
    end
  end

  describe "part 2" do
    @tag :skip
    test "example" do
      assert Day07.part_2(@example_input) == 0
    end

    @tag :skip
    @tag :puzzle_input
    test "puzzle input" do
      assert Day07.part_2(@puzzle_input) == 0
    end
  end
end
