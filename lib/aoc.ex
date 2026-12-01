defmodule Aoc do
  @moduledoc "Shared helpers for Advent of Code solutions."

  @doc "Reads inputs/day_NN.txt and returns it as a list of lines."
  def input(day) do
    day
    |> Integer.to_string()
    |> String.pad_leading(2, "0")
    |> then(&Path.join("inputs", "day_#{&1}.txt"))
    |> read_lines()
  end

  @doc "Reads a file and splits it into non-empty lines."
  def read_lines(path) do
    path
    |> File.read!()
    |> String.split("\n", trim: true)
  end
end
