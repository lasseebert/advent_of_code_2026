defmodule Advent.Day03Test do
  use Advent.Test.Case

  alias Advent.Day03

  @example_input_1 """
  #...#
  .....
  .....
  .....
  #...#
  """

  @example_input_2 """
  .#..#
  .....
  .....
  .#..#
  .....
  """

  @example_input_3 """
  .....
  .....
  .##..
  .##..
  .....
  """

  @example_input_4 """
  #.###
  .##.#
  ##.##
  .#.#.
  .##.#
  """

  @example_input_5 """
  #..#
  .##.
  .##.
  #..#
  """

  @example_input_6 """
  #...#
  .....
  ..#.#
  .....
  #.#.#
  """

  @example_input_7 """
  #...#..
  .......
  ..#...#
  .......
  #...#..
  .......
  ..#...#
  """

  @example_input_8 """
  .##..
  .##.#
  .....
  #.##.
  ..##.
  """

  @example_input_9 """
  #.#.#
  .....
  #.#.#
  .....
  #.#.#
  """

  @example_input_10 """
  #####
  #####
  #####
  #####
  #####
  """

  @example_input_11 """
  #...#
  .....
  .....
  .....
  #...#
  """

  @example_input_12 """
  .#...
  ....#
  .....
  #....
  ...#.
  """

  @example_input_13 """
  ..#..
  .....
  #...#
  .....
  ..#..
  """

  @example_input_14 """
  ....#..
  .......
  #......
  .......
  ......#
  .......
  ..#....
  """

  @example_input_15 """
  #..#..#
  .......
  .......
  #..#..#
  .......
  .......
  #..#..#
  """

  @example_input_16 """
  ..#....
  ....#..
  .#....#
  ...#...
  #....#.
  ..#....
  ....#..
  """

  @example_input_17 """
  #.###
  .##.#
  ##.##
  .#.#.
  .##.#
  """

  @example_input_18 """
  #######
  #######
  #######
  #######
  #######
  #######
  #######
  """

  @puzzle_input File.read!("puzzle_inputs/day_03.txt")

  describe "part 1" do
    test "example 1" do
      assert Day03.part_1(@example_input_1) == 1
    end

    test "example 2" do
      assert Day03.part_1(@example_input_2) == 1
    end

    test "example 3" do
      assert Day03.part_1(@example_input_3) == 1
    end

    test "example 4" do
      assert Day03.part_1(@example_input_4) == 1
    end

    test "example 5" do
      assert Day03.part_1(@example_input_5) == 2
    end

    test "example 6" do
      assert Day03.part_1(@example_input_6) == 2
    end

    test "example 7" do
      assert Day03.part_1(@example_input_7) == 2
    end

    test "example 8" do
      assert Day03.part_1(@example_input_8) == 2
    end

    test "example 9" do
      assert Day03.part_1(@example_input_9) == 5
    end

    test "example 10" do
      assert Day03.part_1(@example_input_10) == 30
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day03.part_1(@puzzle_input) == 364
    end
  end

  describe "part 2" do
    test "example 11" do
      assert Day03.part_2(@example_input_11) == 1
    end

    test "example 12" do
      assert Day03.part_2(@example_input_12) == 1
    end

    test "example 13" do
      assert Day03.part_2(@example_input_13) == 1
    end

    test "example 14" do
      assert Day03.part_2(@example_input_14) == 1
    end

    test "example 15" do
      assert Day03.part_2(@example_input_15) == 6
    end

    test "example 16" do
      assert Day03.part_2(@example_input_16) == 6
    end

    test "example 17" do
      assert Day03.part_2(@example_input_17) == 5
    end

    test "example 18" do
      assert Day03.part_2(@example_input_18) == 196
    end

    @tag :puzzle_input
    test "puzzle input" do
      assert Day03.part_2(@puzzle_input) == 1594
    end
  end
end
