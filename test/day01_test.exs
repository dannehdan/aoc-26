defmodule Aoc.Day01Test do
  use ExUnit.Case, async: true
  import Aoc.TestHelpers

  test "part1 example" do
    assert Aoc.Day01.part1(example(1)) == 186_276
  end

  test "part1 input" do
    IO.inspect(Aoc.Day01.part1(Aoc.input(1)), label: "PART 1: ")
  end

  test "part2 example" do
    assert Aoc.Day01.part2(example(1)) == 193_050
  end

  test "part2 input" do
    IO.inspect(Aoc.Day01.part2(Aoc.input(1)), label: "PART 2: ")
  end
end
