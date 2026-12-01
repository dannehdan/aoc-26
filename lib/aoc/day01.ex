defmodule Aoc.Day01 do
  def part1(lines) do
    lines
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_k, v} -> v end, :desc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _v}, acc -> acc * String.to_integer(k) end)
  end

  def part2(lines) do
    lines
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_k, v} -> v end, :asc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _v}, acc -> acc * String.to_integer(k) end)
  end
end
