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

  def part2(lines) when is_list(lines), do: part2(hd(lines))
  def part2(lines) do
    program =
      lines
      |> String.split("", trim: true)

    distance_map = distance_map()

    score("r", program, 0, distance_map)
  end

  def score(point, map, total, distance_map) when map != [] do
    {next_point, score} =
      map
      |> Enum.map(fn letter ->
        key = point <> letter
        {letter, distance_map[key]}
      end)
      |> Enum.max_by(fn {_k, v} -> v end)

    new_map = List.delete(map, next_point)
    score(next_point, new_map, score + total, distance_map)
  end
  def score(_, _, total, _), do: total

  def distance(starting_letter, target_letter, string_list) do
    start_index = Enum.find_index(string_list, &(&1 == starting_letter))
    target_index = Enum.find_index(string_list, &(&1 == target_letter))

    case target_index - start_index do
      0 -> 6
      result -> Integer.mod(result, 6)
    end
  end

  def distance_map do
    string_list =
      @string
      |> String.split("", trim: true)

    string_list
    |> Enum.reduce(%{}, fn x, acc ->
      Enum.reduce(string_list, acc, fn y, acc ->
        Map.put(acc, x <> y, distance(x, y, string_list))
      end)
    end)
  end
end
