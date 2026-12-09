defmodule Advent.Day08Test do
  use Advent.Test.Case

  alias Advent.Day08

  @example_input """
  Seed: abcde
  Password start: 60
  Password length: 8
  """

  @puzzle_input File.read!("puzzle_inputs/day_08.txt")

  describe "part 1" do
    test "example" do
      assert Day08.part_1(@example_input) == "dceacbed"
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day08.part_1(@puzzle_input) == "kqrbhfpvqrpfkqrb"
    end
  end

  describe "part 2" do
    @tag :skip
    test "example" do
      assert Day08.part_2(@example_input) == 0
    end

    @tag :skip
    @tag :puzzle_input
    test "puzzle input" do
      assert Day08.part_2(@puzzle_input) == 0
    end
  end
end
