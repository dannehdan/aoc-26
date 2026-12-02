defmodule Aoc.Day02 do
  @string "roygbv"

  def part1(lines) when is_list(lines), do: part1(hd(lines))
  def part1(lines) do
    path = "oygbv"

    sequence = String.split(lines, "", trim: true)

    [final_journey, _] =
      sequence
      |> Enum.reduce(["", path], fn next_marker, [acc, path] ->
        [journey, new_path] = find_next_waypoint(next_marker, path)

        journey = next_marker <> acc  <> journey
        path = new_path

        [journey, path]
      end)

    String.length(final_journey)
  end

  defp find_next_waypoint(marker, path) do
    case String.split(path, marker, parts: 2) do
      [journey, new_path] -> [journey, new_path]
      [_]-> find_next_waypoint(marker, path <> @string)
    end
  end

  def part2(lines) do
    lines
    |> length()
  end
end
