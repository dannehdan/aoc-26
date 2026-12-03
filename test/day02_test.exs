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

  describe "part 2" do
    test "part2 example" do
      assert Aoc.Day02.part2("rybryb") == 32
      assert Aoc.Day02.part2("vrvbvg") == 33
      assert Aoc.Day02.part2("groovyyoyo") == 55
      assert Aoc.Day02.part2("roygbvroygbvroygbv") == 103
    end

    test "part2 input" do
      IO.puts(Aoc.Day02.part2(Aoc.input(2)))
    end
  end
end
