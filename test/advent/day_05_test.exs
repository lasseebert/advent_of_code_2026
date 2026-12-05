defmodule Advent.Day05Test do
  use Advent.Test.Case

  alias Advent.Day05

  @example_input """
  [9] [*9] [/2] [1->9] [oct] [bksp]
  """

  @puzzle_input File.read!("puzzle_inputs/day_05.txt")

  describe "part 1" do
    test "example" do
      assert Day05.part_1(@example_input) == 4268
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day05.part_1(@puzzle_input) == 18_827
    end
  end

  describe "part 2" do
    @tag :skip
    test "example" do
      assert Day05.part_2(@example_input) == 0
    end

    @tag :skip
    @tag :puzzle_input
    test "puzzle input" do
      assert Day05.part_2(@puzzle_input) == 0
    end
  end
end
