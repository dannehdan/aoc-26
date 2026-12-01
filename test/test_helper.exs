defmodule Aoc.TestHelpers do
  @doc "Reads test/examples/dayNN.txt (or dayNN_<suffix>.txt) as a list of lines."
  def example(day, suffix \\ nil) do
    name = "day" <> String.pad_leading(Integer.to_string(day), 2, "0")
    name = if suffix, do: "#{name}_#{suffix}", else: name

    Path.join([__DIR__, "examples", name <> ".txt"])
    |> Aoc.read_lines()
  end
end

ExUnit.start()
