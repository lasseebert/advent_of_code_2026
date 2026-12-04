defmodule Advent.Day04Test do
  use Advent.Test.Case

  alias Advent.Day04

  @example_input_part_1 """
  rgbrgbrgbr
  ?rv
  o??v???y
  ??bg?v??
  ??b?????
  ???
  """

  @example_input_part_2 """
  rro??
  ?g
  ?g???
  ??r?????
  ??g?
  ??
  yy?v?o
  ???v
  b?g??
  ?y??v?or
  ????r?o
  ??
  ?????
  ?r??v?r
  """

  @puzzle_input File.read!("puzzle_inputs/day_04.txt")

  describe "part 1" do
    test "example" do
      assert Day04.part_1(@example_input_part_1) == 16
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day04.part_1(@puzzle_input) == 8139
    end
  end

  describe "part 2" do
    test "example" do
      assert Day04.part_2(@example_input_part_2) == 16
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day04.part_2(@puzzle_input) == 1687
    end
  end
end
