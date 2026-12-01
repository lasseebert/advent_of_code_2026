defmodule Advent.Day01Test do
  use Advent.Test.Case

  alias Advent.Day01

  @example_input """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  @puzzle_input File.read!("puzzle_inputs/day_01.txt")

  describe "part 1" do
    test "example" do
      assert Day01.part_1(@example_input) == 186_276
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day01.part_1(@puzzle_input) == 294_403_265
    end
  end

  describe "part 2" do
    test "example" do
      assert Day01.part_2(@example_input) == 193_050
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day01.part_2(@puzzle_input) == 27_766_011
    end
  end
end
