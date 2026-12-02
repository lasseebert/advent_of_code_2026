defmodule Advent.Day02Test do
  use Advent.Test.Case

  alias Advent.Day02

  @example_input_1 "obbvb"
  @example_input_2 "roygbv"
  @example_input_3 "vbgyor"
  @example_input_4 "vvvvvv"

  @example_input_5 "rrbbyy"
  @example_input_6 "vrvbvg"
  @example_input_7 "groovyyoyo"
  @example_input_8 "roygbvroygbvroygbv"

  @puzzle_input File.read!("puzzle_inputs/day_02.txt")

  describe "part 1" do
    test "example 1" do
      assert Day02.part_1(@example_input_1) == 16
    end

    test "example 2" do
      assert Day02.part_1(@example_input_2) == 11
    end

    test "example 3" do
      assert Day02.part_1(@example_input_3) == 30
    end

    test "example 4" do
      assert Day02.part_1(@example_input_4) == 35
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day02.part_1(@puzzle_input) == 3411
    end
  end

  describe "part 2" do
    test "example 5" do
      assert Day02.part_2(@example_input_5) == 32
    end

    test "example 6" do
      assert Day02.part_2(@example_input_6) == 33
    end

    test "example 7" do
      assert Day02.part_2(@example_input_7) == 55
    end

    test "example 8" do
      assert Day02.part_2(@example_input_8) == 103
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day02.part_2(@puzzle_input) == 5623
    end
  end
end
