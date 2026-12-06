defmodule Advent.Day06Test do
  use Advent.Test.Case

  alias Advent.Day06

  @example_input """
  7-8
  6-9,8
  1-4,6
  5-7,6,2
  9-2,4
  3-1
  8-3
  """

  @puzzle_input File.read!("puzzle_inputs/day_06.txt")

  describe "part 1" do
    test "example" do
      assert Day06.part_1(@example_input) == 6
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day06.part_1(@puzzle_input) == 603
    end
  end

  describe "part 2" do
    test "example" do
      fixture = %{
        1 => {11, 20},
        2 => {10, 22},
        3 => {12, 20}
      }

      assert Day06.part_2(@example_input, fixture, 7) == "12,22"
    end

    @tag :puzzle_input
    test "puzzle input" do
      fixture = %{
        1 => {47, 30},
        2 => {29, 59},
        3 => {56, 35}
      }

      assert Day06.part_2(@puzzle_input, fixture, 2026) == "27,45"
    end
  end
end
