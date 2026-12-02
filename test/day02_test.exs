defmodule Aoc.Day02Test do
  use ExUnit.Case, async: true
  import Aoc.TestHelpers

  test "part1 example" do
    assert Aoc.Day02.part1("obbvb") == 16
    assert Aoc.Day02.part1("roygbv") == 11
    assert Aoc.Day02.part1("vbgyor") == 30
    assert Aoc.Day02.part1("vvvvvv") == 35
  end

  test "part1 input" do
    IO.puts(Aoc.Day02.part1(Aoc.input(2)))
  end

  # test "part2 example" do
  #   # replace with the example answer
  #   assert Aoc.Day02.part2(example(2)) == 0
  # end

  # test "part2 input" do
  #   IO.puts(Aoc.Day02.part2(Aoc.input(2)))
  # end
end
